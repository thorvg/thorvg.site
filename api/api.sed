s/@note Experimental API/@experimental/g
s/@deprecated /@deprecatedapi /g

# Keep the original group ID for existing links, but only group enumerations.
s/@defgroup ThorVG ThorVG/@defgroup ThorVG Enumerations/
s/ThorVG classes and enumerations providing C++ APIs\./Enumerations used by the ThorVG C++ API./
/^ \* \\{$/d
/^\/\*\* @}\*\/$/d
/^enum struct /i /** @ingroup ThorVG */
