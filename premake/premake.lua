--[[
  Copyright (c) 2013 David Young dayoung@goliathdesigns.com

  This software is provided 'as-is', without any express or implied
  warranty. In no event will the authors be held liable for any damages
  arising from the use of this software.

  Permission is granted to anyone to use this software for any purpose,
  including commercial applications, and to alter it and redistribute it
  freely, subject to the following restrictions:

  1. The origin of this software must not be misrepresented; you must not
  claim that you wrote the original software. If you use this software
  in a product, an acknowledgment in the product documentation would be
  appreciated but is not required.

  2. Altered source versions must be plainly marked as such, and must not be
  misrepresented as being the original software.

  3. This notice may not be removed or altered from any source
  distribution.
]]

solution( "Learning Game AI Programming" )
	location( "../build/" )
	configurations( { "Debug", "Release" } )
	platforms( { "x32", "x64" } )

-- configuration shared between all projects
	language( "C++" )
	includedirs( { "../src/%{prj.name}/include/" } )
    warnings( "Extra" )
	flags( {
		"FatalWarnings",
		"MultiProcessorCompile",
		"NoEditAndContinue",
		"NoImplicitLink",
		"NoImportLib",
		"NoIncrementalLink",
		"NoMinimalRebuild",
		"StaticRuntime"
	} )
	vpaths( {
		["include/*"] = {
			"src/%{prj.name}/include/**.h",
			"src/%{prj.name}/include/**.hpp"
		},
		["script/*"] = {
			"src/%{prj.name}/script/**.lua"
		},
		["src/*"] = {
			"src/%{prj.name}/src/**.c",
			"src/%{prj.name}/src/**.cpp"
		}
	} )

-- platform(windows/linux) specific configurations
	configuration( "windows" )
-- fatal linker warnings
		linkoptions ( { "/WX" } )
	configuration( "linux" )
	configuration( "*" )

-- solution configuration specific configurations
	configuration( "Debug" )
-- debug symbols
		flags( { "Symbols" } )
	configuration( "Release" )
-- optimized build
		optimize( "Full" )
		flags( { "Symbols" } )
		defines( { "NDEBUG" } )
	configuration( "*" )

-- platform configurations
	configuration( "x32" )
		vectorextensions( "SSE" )
		vectorextensions( "SSE2" )
-- build for x86-32bit machines
		linkoptions( "/MACHINE:X86" )
	configuration( "x64" )
-- build for x86-64bit machine
		linkoptions( "/MACHINE:X64" )
	configuration( "*" )

-- configurations for executables
	configuration( { "ConsoleApp or WindowedApp", "x32", "Debug" } )
		targetdir( "../bin/x32/debug" )
		libdirs( { "../lib/x32/debug" } )
	configuration( { "ConsoleApp or WindowedApp", "x32", "Release" } )
		targetdir( "../bin/x32/release" )
		libdirs( { "../lib/x32/release" } )
	configuration( { "ConsoleApp or WindowedApp", "x64", "Debug" } )
		targetdir( "../bin/x64/debug" )
		libdirs( { "../lib/x64/debug" } )
	configuration( { "ConsoleApp or WindowedApp", "x64", "Release" } )
		targetdir( "../bin/x64/release" )
		libdirs( { "../lib/x64/release" } )
	configuration( "*" )

-- configurations for static libraries
	configuration( { "StaticLib", "x32", "Debug" } )
		targetdir( "../lib/x32/debug" )
	configuration( { "StaticLib", "x32", "Release" } )
		targetdir( "../lib/x32/release" )
	configuration( { "StaticLib", "x64", "Debug" } )
		targetdir( "../lib/x64/debug" )
	configuration( { "StaticLib", "x64", "Release" } )
		targetdir( "../lib/x64/release" )
	configuration( "*")

--------------------------------------------------------------------------------
-- Demo application definitions
--------------------------------------------------------------------------------

	group( "Demos" )
    dofile("demos.lua");
    group( "Framework" )
    dofile("framework.lua");
	group( "Libraries1" )
    dofile("libraries.lua");
