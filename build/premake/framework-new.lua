local function CreateSandboxProject( projectName )
	project( projectName )
		kind( "WindowedApp" )
		location( "../" .. _ACTION .. "/projects/%{prj.name}" )
		debugdir( "$(OutDir)" )
-- increase precompiled header allocation limit
		buildoptions( { "/Zm256" } )
-- link against all other libraries
		links( {
			"bullet_collision",
			"bullet_dynamics",
			"bullet_linearmath",
			"demo_framework",
			"detour",
			"freeimage",
			"freetype",
			"gorilla_audio",
			"libjpeg",
			"libogg",
			"libopenjpeg",
			"libpng",
			"libraw",
			"libtiff4",
			"libvorbis",
			"lua",
			"ogre3d",
			"ogre3d_direct3d9",
			"ogre3d_gorilla",
			"ogre3d_particlefx",
			"ogre3d_procedural",
			"ois",
			"openexr",
			"opensteer",
			"recast",
			"zlib",
			"zzip"
		} )
		configuration( { "windows" } )
-- add the directx include directory
			buildoptions( { "/I \"$(DXSDK_DIR)/Include/\"" } )
-- link against directx libraries
			links( {
				"d3d9",
				"dinput8",
				"dxguid",
				"d3dx9",
				"DxErr"
			} )
-- static linking against ogre requires linking against ogre's resource file
			linkoptions( "OgreWin32Resources.res" )
		configuration( { "windows", "x32", "Debug" } )
			libdirs( {
				"\"../" .. _ACTION .. "/projects/ogre3d/obj/x32/Debug\"",
				"\"$(DXSDK_DIR)/Lib/x86\"",
			} )
		configuration( { "windows", "x32", "Release" } )
			libdirs( {
				"\"../" .. _ACTION .. "/projects/ogre3d/obj/x32/Release\"",
				"\"$(DXSDK_DIR)/Lib/x86\"",
			} )
		configuration( { "windows", "x64", "Debug" } )
			libdirs( {
				"\"../" .. _ACTION .. "/projects/ogre3d/obj/x64/Debug\"",
				"\"$(DXSDK_DIR)/Lib/x64\""
			} )
		configuration( { "windows", "x64", "Release" } )
			libdirs( {
				"\"../" .. _ACTION .. "/projects/ogre3d/obj/x64/Release\"",
				"\"$(DXSDK_DIR)/Lib/x64\""
			} )
		configuration( "*" )
		includedirs( {
			"../../src/",
			"../../src/bullet_collision/include/",
			"../../src/bullet_dynamics/include/",
			"../../src/bullet_linearmath/include/",
			"../../src/demo_framework/include",
			"../../src/ois/include/",
			"../../src/ogre3d/include/",
			"../../src/ogre3d_direct3d9/include/"
		} )
		-- TODO(David Young 6-8-13): the current premake-dev doesn't support
		-- %{prj.name} within "files"
		files( {
			"../../src/" .. projectName .. "/include/**.h",
			"../../src/" .. projectName .. "/src/**.cpp",
			"../../src/" .. projectName .. "/script/**.lua"
		} )
end

    group( "Framework" )
	project( "demo_framework" )
		kind( "StaticLib" )
		location( "../" .. _ACTION .. "/projects/demo_framework" )
		pchheader( "PrecompiledHeaders.h" )
		pchsource( "../../src/demo_framework/src/PrecompiledHeaders.cpp" )
		buildoptions( { "/Zm256" } )
		includedirs( {
			"../../src/",
			"../../src/bullet_collision/include/",
			"../../src/bullet_dynamics/include/",
			"../../src/bullet_linearmath/include/",
			"../../src/ois/include/",
			"../../src/ogre3d/include/",
			"../../src/ogre3d_direct3d9/include/"
		} )
		configuration( { "windows" } )
			buildoptions( { "/I \"$(DXSDK_DIR)/Include/\"" } )
		configuration( { "*" } )
		files( {
			"../../src/demo_framework/include/**.h",
			"../../src/demo_framework/src/**.cpp",
			"../../src/demo_framework/script/**.lua"
		} )

	CreateSandboxProject( "demo_framework_test" );
		kind( "ConsoleApp" );
		-- postbuildcommands( { "cd \"$(OutDir)\" & \"$(TargetPath)\"" } );
