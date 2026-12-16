/*
 * Stub for builds with both GearUP and UU plugins disabled
 * (RTCONFIG_GEARUPPLUGIN=n and RTCONFIG_UUPLUGIN=n).
 *
 * The prebuilt libwebapi.so still references gu_support_status(), which is
 * otherwise provided only by uu_utils.c. Report the feature as hidden so no
 * GearUP-dependent UI is exposed.
 */
int gu_support_status(void)
{
	return 0; /* GU_HIDDEN */
}
