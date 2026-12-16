# Drop known AsusWrt SDK noise from the CI console.
# The full compiler output is kept by tee in the build log artifact.
# Warnings under router userspace (shared, httpd, rc, www, rom, lib) stay visible.

function ours(line) {
	return line ~ /\/router\/(shared|httpd|rc|www|rom|lib)\//
}

function noise(line) {
	if (line ~ /warning: overriding recipe for target 'all'/) return 1
	if (line ~ /warning: ignoring old recipe for target 'all'/) return 1
	if (line ~ /warning: "(LINUX_VERSION_CODE|KERNEL_VERSION)" redefined/) return 1
	if (line ~ /override: reassigning to symbol/) return 1
	if (line ~ /choice default symbol/) return 1
	if (line ~ /defaults for choice values not supported/) return 1
	if (line ~ /ignoring type redefinition/) return 1
	if (line ~ /trying to assign nonexistent symbol/) return 1
	if (line ~ /refer to undefined symbol/) return 1
	if (line ~ /could not find .*\/\.[^[:space:]]+\.cmd/) return 1
	if (line ~ /requires depmod/) return 1
	if (line ~ /multi-line strings not supported/) return 1
	if (line ~ /Abort compilation on any warning/) return 1
	if (line ~ /-z norelro ignored/) return 1
	if (line ~ /(^|[^[:alnum:]_])warning:/ && !ours(line)) return 1
	return 0
}

function include_stack(line) {
	return line ~ /: In file included from / ||
		line ~ /^In file included from / ||
		line ~ /^[[:space:]]+from .*:[0-9]+[,:]?[[:space:]]*$/ ||
		line ~ /^[[:space:]]+from <command-line>:/
}

function context(line) {
	return line ~ /: In function / ||
		line ~ /: At top level/ ||
		include_stack(line)
}

function snippet(line) {
	return line ~ /^[[:space:]]*[0-9]+ \|/ ||
		line ~ /^[[:space:]]*\|/ ||
		line ~ /: note:/ ||
		line ~ /^note:/
}

BEGIN { held = 0; skip = 0 }

function flush_held() {
	for (i = 1; i <= held; i++) print hold[i]
	held = 0
}

{
	if (skip) {
		if (snippet($0) || include_stack($0)) next
		skip = 0
	}
	if (context($0)) {
		held++
		hold[held] = $0
		next
	}
	if (noise($0)) {
		held = 0
		skip = 1
		next
	}
	flush_held()
	print
	fflush()
}

END { flush_held() }
