workspace( "Learning Game AI Programming" )
	location( "../" .. _ACTION )
	configurations( { "Debug", "Release" } )
	platforms( { "x32", "x64" } )

    -- shared between all projects
	language( "C++" )
	includedirs( { "../../src/%{prj.name}/include/" } )
    warnings( "Extra" )
	-- replaces flags
	fatalwarnings { "All" }
    multiprocessorcompile "On"
	editandcontinue "Off"
    implicitlink "Off"
    useimportlib "Off"
	incrementallink "Off"
    minimalrebuild "Off"
    staticruntime "On"

	--[[flags( {
		"FatalWarnings",
		"MultiProcessorCompile",
		"NoEditAndContinue",
		"NoImplicitLink",
		"NoImportLib",
		"NoIncrementalLink",
		"NoMinimalRebuild",
		"StaticRuntime"
	} )
	]]--
	vpaths( {
		["include/*"] = {
			"../../src/%{prj.name}/include/**.h",
			"../../src/%{prj.name}/include/**.hpp"
		},
		["script/*"] = {
			"../../src/%{prj.name}/script/**.lua"
		},
		["src/*"] = {
			"../../src/%{prj.name}/src/**.c",
			"../../src/%{prj.name}/src/**.cpp"
		}
	} )

-- platform(windows/linux) specific configurations
	filter( "windows" )
-- fatal linker warnings
		linkoptions ( { "/WX" } )
	filter( "linux" )
	filter( "*" )

-- solution configuration specific configurations
	filter( "Debug" )
-- debug symbols
		--flags( { "Symbols" } )
		symbols "On"
	filter( "Release" )
-- optimized build
		optimize( "Full" )
		--flags( { "Symbols" } )
		symbols "On"
		defines( { "NDEBUG" } )
	filter( "*" )

-- platform configurations
	filter( "x32" )
		vectorextensions( "SSE" )
		vectorextensions( "SSE2" )
-- build for x86-32bit machines
		linkoptions( "/MACHINE:X86" )
	filter( "x64" )
-- build for x86-64bit machine
		linkoptions( "/MACHINE:X64" )
	filter( "*" )

-- configurations for executables
	filter( { "ConsoleApp or WindowedApp", "x32", "Debug" } )
		targetdir( "../../bin/x32/debug" )
		libdirs( { "../../lib/x32/debug" } )
	filter( { "ConsoleApp or WindowedApp", "x32", "Release" } )
		targetdir( "../../bin/x32/release" )
		libdirs( { "../../lib/x32/release" } )
	filter( { "ConsoleApp or WindowedApp", "x64", "Debug" } )
		targetdir( "../../bin/x64/debug" )
		libdirs( { "../../lib/x64/debug" } )
	filter( { "ConsoleApp or WindowedApp", "x64", "Release" } )
		targetdir( "../../bin/x64/release" )
		libdirs( { "../../lib/x64/release" } )
	filter( "*" )

-- configurations for static libraries
	filter( { "StaticLib", "x32", "Debug" } )
		targetdir( "../../lib/x32/debug" )
	filter( { "StaticLib", "x32", "Release" } )
		targetdir( "../../lib/x32/release" )
	filter( { "StaticLib", "x64", "Debug" } )
		targetdir( "../../lib/x64/debug" )
	filter( { "StaticLib", "x64", "Release" } )
		targetdir( "../../lib/x64/release" )
	filter( "*")

--------------------------------------------------------------------------------
-- Demo application definitions
--------------------------------------------------------------------------------

    dofile("demos-new.lua");
	
    dofile("framework-new.lua");
    
	dofile("libraries-new.lua");
