(*#### DECLARATIE ####*)
// I/O van een magazijn, gekoppeld via referenties in initialize()
TYPE magazijnIO :
STRUCT
	Ix_MagazijnLeeg			: REFERENCE TO BOOL;
	Ix_UitstoterBekerIn		: REFERENCE TO BOOL;
	Ix_UitstoterBekerUit	: REFERENCE TO BOOL;
	Qx_BekerUitstoten		: REFERENCE TO BOOL;
END_STRUCT
END_TYPE

