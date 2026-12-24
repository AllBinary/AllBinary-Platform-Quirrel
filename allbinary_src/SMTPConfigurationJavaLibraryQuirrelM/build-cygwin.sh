#!/usr/bin/env bash

# Checks the Quirrel files the Quirrel converter generated with Quirrel's sq (C:/quirrel/build/bin/Release/sq.exe, Gaijin's
# Squirrel fork, run with its static analyzer -sa). Like the Squirrel build (sqcheck), the hand written runtime, the Quirrel
# sources of the dependencies (META-INF/quirrel/src of their jars) and this project are loaded into one VM: a generated
# driver (jcheck.nut) requires every file in rounds, which compiles it (Quirrel has no implicit root table lookup, so an
# unknown name is a compile error) and creates every class (a class whose base class file has not run yet runs again in the
# next round). Then every static initializer of this project's classes runs (jclinit and every staticGet_ function the
# class declares), and the analyzer reports every ::name that nothing defines (w295 undefined-global).
# A compile error, a class that can not be created or an undefined global in this project's files fails the build, and so
# does a driver that does not finish (no "jcheck done" line or no static initializer count line). A static initializer that
# throws (Java leaves that exception to the caller too: no device in the check) is reported with its exception class
# ("Quirrel static initializer <Class>.<field> left exception <class>: <message> (..., reset)") and reset, and the count
# line "Quirrel static initializers run: N (K left an exception)" closes the report (Tier 3, Fennel precedent). A dependency file that can not be loaded (a
# class of an optional dependency of a dependency, which is not transitive like Java) is only counted.
# sq exits 0 even after errors, so the output is parsed. This project's sources are written to <output>/src.
# The analyzer runs on this project's files only (semfix s7, 2026-12-23): the runtime and dependency files are compiled with
# compilestring (no analyzer; they were analyzed in their own modules, and only this project's findings count), this
# project's files with require (analyzed). The analyzer's undefined-global check knows the globals of the files it analyzed,
# so at the end a generated stub (jdepglobals.nut, analyzed) declares every ::name <- of the runtime and dependency files
# that loaded. Analyzing every dependency file took over 4 GB in large modules (microemu-javase-swt with SWT). A project
# file over QUIRREL_ANALYZE_MAX_BYTES (SWT OS.nut) is loaded without the analyzer too, and the driver checks the ::names it
# uses against the loaded globals and the base library ("jcheck undefined global", counted like w295).
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Quirrel sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

# A short temporary copy keeps the paths under the Windows 260 character limit
short_tree="$(mktemp -d /tmp/qrXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/r" "$short_tree/d" "$short_tree/p"
cp -R "$runtime_dir/." "$short_tree/r/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/d/"
fi
cp -R "$source_dir/." "$short_tree/p/"

# A class of this project replaces a dependency class with the same name like the Java class path, so a dependency file
# with a class of this project is not loaded
project_classes="$object_dir/project-classes.txt"
find "$short_tree/p" -type f -name '*.nut' -exec sed -n 's/^::\([A-Za-z0-9_]*\) <- class.*/\1/p' {} + | sort -u > "$project_classes"

files="$object_dir/files.txt"
{
    # allbinary_java.nut first, then the java/... classes
    find "$short_tree/r" -maxdepth 1 -type f -name '*.nut' | sort
    find "$short_tree/r" -mindepth 2 -type f -name '*.nut' | sort
    # one grep and one awk for all dependency files (a process per file made the check take minutes per module in
    # Cygwin): the files that declare a class of this project are left out
    find "$short_tree/d" -type f -name '*.nut' | sort > "$object_dir/dependency-files.txt"
    if [ -s "$object_dir/dependency-files.txt" ]; then
        (cd "$short_tree/d" && find . -type f -name '*.nut' -exec grep -H -o '^::[A-Za-z0-9_]* <- class' {} + ) \
            | sed 's|^\./||; s|:::\([A-Za-z0-9_]*\) <- class$| \1|' > "$object_dir/dependency-classes.txt"
        awk -v prefix="$short_tree/d/" 'FILENAME == ARGV[1] { project[$0] = 1; next }
            FILENAME == ARGV[2] { if ($2 in project) skip[prefix $1] = 1; next }
            !($0 in skip) { print }' "$project_classes" "$object_dir/dependency-classes.txt" "$object_dir/dependency-files.txt"
    fi
    find "$short_tree/p" -type f -name '*.nut' | sort
} | cygpath -m -f - > "$files"

project_prefix="$(cygpath -m "$short_tree/p")"
# The globals the runtime, dependency and project files declare: "<file relative to the short tree> <name>"
(cd "$short_tree" && grep -rHo '::[A-Za-z_][A-Za-z0-9_]*[[:space:]]*<-' r d p) \
    | sed -n 's|^\([^:]*\):::\([A-Za-z_][A-Za-z0-9_]*\).*|\1 \2|p' | sort -u > "$object_dir/dependency-globals.txt"
# A project file over QUIRREL_ANALYZE_MAX_BYTES is not analyzed (the analyzer compares every pair of class members: SWT
# OS.nut, 1.4 MB, alone took over 4 GB); the driver checks its ::names against the loaded globals instead (like w295)
analyze_max_bytes="${QUIRREL_ANALYZE_MAX_BYTES:-1000000}"
find "$short_tree/p" -type f -name '*.nut' -size +"${analyze_max_bytes}c" | sort | cygpath -m -f - > "$object_dir/project-files-large.txt"
: > "$object_dir/large-file-globals.txt"
while IFS= read -r large; do
    # string literals and // comments are left out first, as the analyzer does
    sed -E -e 's/"([^"\\]|\\.)*"/""/g' -e 's|//.*$||' "$(cygpath -u "$large")" | grep -o '::[A-Za-z_][A-Za-z0-9_]*' \
        | sort -u | while IFS= read -r used; do
        echo "$large ${used#::}"
    done >> "$object_dir/large-file-globals.txt"
done < "$object_dir/project-files-large.txt"
grep -F "$project_prefix/" "$files" | grep -vxF -f "$object_dir/project-files-large.txt" > "$object_dir/project-files.txt"
# A project with more than QUIRREL_ANALYZE_CHUNK files can be analyzed in parts (off by default: SWT 4.4.2, 790 analyzed
# files in one sq, peaked at 766 MB): every part loads everything, analyzes its share of this project's files (the others are
# compiled with compilestring) and the first part also runs the static initializers
analyze_chunk="${QUIRREL_ANALYZE_CHUNK:-100000}"
(cd "$object_dir" && split -l "$analyze_chunk" -d -a 3 project-files.txt analyze-part-)
[ -e "$object_dir/analyze-part-000" ] || : > "$object_dir/analyze-part-000"
parts=( "$object_dir"/analyze-part-* )

# write_driver <driver> <analyzed files> <first part true|false>
write_driver() {
{
    echo "// Generated by build-cygwin.sh: loads the runtime, the dependencies and $artifact, then runs the static initializers"
    echo "let janalyzed = {"
    sed 's/.*/    ["&"] = true,/' "$2"
    echo "}"
    echo "let jfirstpart = $3"
    echo "let jfiles = ["
    sed 's/.*/    "&",/' "$files"
    echo "]"
    echo "let jprojectclasses = ["
    sed 's/.*/    "&",/' "$project_classes"
    echo "]"
    echo "let jtree = \"$(cygpath -m "$short_tree")\""
    echo "let jprojectprefix = \"$project_prefix/\""
    echo "let jdependencyglobals = ["
    sed 's/^\([^ ]*\) \(.*\)$/    ["\1", "\2"],/' "$object_dir/dependency-globals.txt"
    echo "]"
    echo "let jlargefileglobals = ["
    sed 's/^\([^ ]*\) \(.*\)$/    ["\1", "\2"],/' "$object_dir/large-file-globals.txt"
    echo "]"
    cat <<'EOF'
// The runtime and dependency files are compiled with compilestring (not analyzed), this part's project files with require
// (analyzed when sq runs with -sa)
let jiomodule = require("io")
let jdependencybindings = { require = require }
let jloaded = {}
let jloadedanalyzed = {}
let jload = function(file) {
    if (file in janalyzed) {
        require(file)
        jloadedanalyzed[file] <- true
        return
    }
    let input = jiomodule.file(file, "rb")
    let size = input.len()
    let bytes = input.readblob(size)
    input.close()
    local text = bytes.as_string()
    if (size >= 3 && bytes[0] == 0xEF && bytes[1] == 0xBB && bytes[2] == 0xBF) text = text.slice(3)
    local code = null
    try {
        code = compilestring(text, file, jdependencybindings)
    } catch (e) {
        throw $"Failed to compile {file}: {e}"
    }
    code.call(null)
    jloaded[file] <- true
}
local pending = jfiles
local progress = true
let errors = {}
while (pending.len() > 0 && progress) {
    progress = false
    let failed = []
    foreach (file in pending) {
        try {
            jload(file)
            progress = true
            if (file in errors) errors.rawdelete(file)
        } catch (e) {
            errors[file] <- e
            // a compile error does not change in the next round
            if (!(typeof e == "string" && e.startswith("Failed to compile"))) failed.append(file)
        }
    }
    pending = failed
}
// The loads are the same in every part: the first part reports them and runs the static initializers
local statics = 0
if (jfirstpart) {
foreach (file in jfiles) {
    if (file in errors) println($"jcheck error: {file}: {errors[file]}")
}
// The static initializers of this project's classes: jclinit (static blocks) and every staticGet_ the class declares
// (an inherited one is the same function as its base class's)
// A class that no loaded file defines, reached through a dependency's code, is a class of an optional dependency of a
// dependency (not transitive, like the Java class path at run time): only counted. This project's own references to a
// missing class are the analyzer's undefined globals.
// Tier 3 (like Java, where a static initializer that throws leaves the exception to its caller): a static initializer that
// throws is reported with its exception class and reset (its ::jstatic key is removed, so the next use runs it again), and
// the check goes on. Only a driver that does not finish (no "jcheck done" or no count line) fails the build here.
local staticruns = 0
local staticresets = 0
let jstaticfailure = function(label, key, e) {
    local missing = null
    if (typeof e == "string" && e.startswith("the index '") && e.endswith("' (type='string') does not exist")) {
        missing = e.slice(11, e.len() - 32)
    }
    if (missing != null && missing.len() > 0 && missing[0] >= 'A' && missing[0] <= 'Z' && !(missing in getroottable())) {
        println($"jcheck static missing class: {label}: {missing}")
    } else {
        let thrown = ::jcatch(e)
        local message = null
        try { message = ::jstr(thrown.getMessage_0()) } catch (ignored) { message = ::jstr(e) }
        let kind = typeof e == "instance" ? "thrown" : "script error"
        println($"Quirrel static initializer {label} left exception {thrown.getclass().jpackage}.{thrown.getclass().jclassname}: {message} ({kind}, reset)")
        staticresets++
    }
    if (key in ::jstatic) ::jstatic.rawdelete(key)
}
foreach (name in jprojectclasses) {
    if (!(name in getroottable())) continue
    let cls = getroottable()[name]
    if (typeof cls != "class") continue
    let base = cls.getbase()
    if (cls.rawin("jstaticinit") && (base == null || !base.rawin("jstaticinit") || base.jstaticinit != cls.jstaticinit)) {
        staticruns++
        try {
            ::jclinit(cls)
        } catch (e) {
            jstaticfailure($"{name}.<clinit>", cls.jclassname + ".<clinit>", e)
        }
    }
    foreach (key, value in cls) {
        if (typeof key != "string" || !key.startswith("staticGet_")) continue
        if (base != null && base.rawin(key) && base[key] == value) continue
        staticruns++
        try {
            value.call(cls)
            statics++
        } catch (e) {
            jstaticfailure($"{name}.{key.slice(10)}", cls.jclassname + "." + key.slice(10), e)
        }
    }
}
println($"Quirrel static initializers run: {staticruns} ({staticresets} left an exception)")
// The project files too large for the analyzer: every ::name they use must be declared (::name <-) by a file that loaded,
// be a loaded global or a base library name (the analyzer's w295 rule)
let jdeclarednames = {}
foreach (pair in jdependencyglobals) {
    let path = $"{jtree}/{pair[0]}"
    if (path in jloaded || path in jloadedanalyzed) jdeclarednames[pair[1]] <- true
}
foreach (pair in jlargefileglobals) {
    if (!(pair[0] in jloaded) || pair[1] in jdeclarednames || pair[1] in getroottable() || pair[1] in jdependencybindings) continue
    println($"jcheck undefined global: {pair[0]}: {pair[1]}")
}
}
// The analyzer saw only this part's project files: a stub declares the globals of the other files that loaded
let jstubfile = $"{jtree}/jdepglobals.nut"
let jstub = jiomodule.file(jstubfile, "wb")
jstub.writestring("// Generated by jcheck.nut: the globals of the runtime and dependency files that loaded (not analyzed)\n")
jstub.writestring("return function() {\n")
let jstubnames = {}
foreach (pair in jdependencyglobals) {
    if (!($"{jtree}/{pair[0]}" in jloaded) || pair[1] in jstubnames) continue
    jstubnames[pair[1]] <- true
    jstub.writestring($"    ::{pair[1]} <- null\n")
}
jstub.writestring("}\n")
jstub.close()
require(jstubfile)
if (jfirstpart) {
    println($"jcheck done: {jfiles.len()} files, {statics} static fields, {jstubnames.len()} dependency globals")
} else {
    println($"jcheck analysis part done: {janalyzed.len()} files analyzed")
}
EOF
} > "$1"
}

echo "Quirrel sources: $(find "$source_dir" -name '*.nut' | wc -l)"
output=""
part_number=0
for part in "${parts[@]}"; do
    driver="$short_tree/jcheck$part_number.nut"
    first=false
    [ "$part_number" = 0 ] && first=true
    write_driver "$driver" "$part" "$first"
    cp "$driver" "$object_dir/jcheck$part_number.nut"
    part_output="$(cd "$short_tree" && "$compiler" "${compiler_flags[@]}" "$(cygpath -m "$driver")" 2>&1 | tr -d '\r')"
    output="$output$part_output"$'\n'
    part_number=$((part_number + 1))
done
if [ "$part_number" -gt 1 ]; then
    echo "Quirrel analyzer parts: $part_number"
fi
echo "$output" > "$object_dir/sq-output.txt"

# A diagnostic is "ERROR: message" or "WARNING: wNNN (name) message" followed by the line "path:line:column"
diagnostics="$(echo "$output" | awk '/^(ERROR|WARNING): / { message = $0; next } message != "" && /^[A-Za-z]:\/.*:[0-9]+:[0-9]+$/ { print $0 " " message } { message = "" }')"
project_problems="$(
    echo "$diagnostics" | grep -F "$project_prefix" | grep -E ' ERROR: | WARNING: w295 '
    echo "$output" | grep -E '^jcheck error: ' | grep -F "$project_prefix"
    echo "$output" | grep -E '^jcheck undefined global: ' | grep -F "$project_prefix"
)"
large_files="$(grep -c . "$object_dir/project-files-large.txt")"
if [ "$large_files" != "0" ]; then
    echo "Quirrel files not analyzed (over $analyze_max_bytes bytes; undefined globals checked by the driver): $large_files"
fi
# Static initializers that left an exception were reset (reported, not failures); the count line is required
echo "$output" | grep -E '^Quirrel static initializer .* left exception '
count_line="$(echo "$output" | grep -E '^Quirrel static initializers run: ')"
if [ -n "$count_line" ]; then
    echo "$count_line"
else
    project_problems="${project_problems}"$'\n'"no Quirrel static initializer count line"
fi
project_problems="$(echo "$project_problems" | grep -v '^$')"
dependency_problems="$(echo "$output" | grep -E '^jcheck error: ' | grep -vF "$project_prefix" | grep -c .)"
if [ "$dependency_problems" != "0" ]; then
    echo "Quirrel dependency files not loaded (optional dependencies): $dependency_problems"
fi
missing_classes="$(echo "$output" | grep -c '^jcheck static missing class: ')"
if [ "$missing_classes" != "0" ]; then
    echo "Quirrel static initializers that reach a class of an optional dependency: $missing_classes"
    echo "$output" | grep '^jcheck static missing class: ' | head -5
fi
echo "Quirrel analyzer warnings: $(echo "$diagnostics" | grep -c ' WARNING: ')"
done_line="$(echo "$output" | grep -E '^jcheck done: ')"
parts_done="$(echo "$output" | grep -c '^jcheck analysis part done: ')"
if [ "$parts_done" != "$((part_number - 1))" ]; then
    project_problems="${project_problems}"$'\n'"jcheck analysis parts finished: $parts_done of $((part_number - 1))"
    project_problems="$(echo "$project_problems" | grep -v '^$')"
fi
if [ -z "$done_line" ]; then
    echo "$output" | tail -20
    project_problems="${project_problems}"$'\n'"jcheck driver did not finish"
    project_problems="$(echo "$project_problems" | grep -v '^$')"
fi
if [ -z "$project_problems" ]; then
    echo "Quirrel loaded: $artifact ($done_line)"
    exit 0
fi
echo "$project_problems" | sed "s|$project_prefix/||" | head -50
echo "Quirrel problems: $(echo "$project_problems" | grep -c .)"
echo "Quirrel build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
