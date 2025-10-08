include "msdfgen"

project "msdf-atlas-gen"
	kind "StaticLib"
	language "C++"
	cppdialect "C++17"
    staticruntime "on"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	files
	{
		"msdf-atlas-gen/**.h",
    	"msdf-atlas-gen/**.hpp",
    	"msdf-atlas-gen/**.cpp"
	}

	includedirs
	{
		"msdf-atlas-gen",
		"msdfgen",
		"msdfgen/include"
	}

	defines
	{
		"_CRT_SECURE_NO_WARNINGS"
	}

	links
	{
		"msdfgen"
	}

    filter "configurations:Debug"
        defines "FLARE_DEBUG"
        runtime "Debug"
        symbols  "on"

    filter "configurations:Release"
        defines "FLARE_RELEASE"
        runtime "Release"
        symbols  "off"


    filter "configurations:Ship"
        defines "FLARE_DEBUG"
        runtime "Release"
        symbols  "off"
