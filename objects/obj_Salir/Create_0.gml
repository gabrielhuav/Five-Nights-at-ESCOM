// Apple Human Interface Guidelines: iOS apps must not expose a Quit button.
if (os_type == os_ios) {
    instance_destroy();
}
