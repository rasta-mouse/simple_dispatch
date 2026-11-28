name        "Simple Dispath Table"
describe    "Demonstrate Crystal Palace's Dispath Table feature"
author      "@_RastaMouse"
license     "MIT"
reference   "https://aff-wg.org/2026/11/24/adding-a-little-more-zip/"

x86:
	load "bin/main.x86.o"
		make pic +gofirst +optimize

		run "../simple_pic/services.spec"
		mergelib "../libtcg/libtcg.x86.zip

		load "bin/obj1.x86.o"
			merge
			dispatch "main" 0x01 "_foo"
		
		load "bin/obj2.x86.o"
			merge
			dispatch "main" 0x02 "_bar"

		load "bin/obj3.x86.o"
			merge
			dispatch "main" 0x03 "_baz"

		disassemble "out.x86.txt"

		export

x64:
	load "bin/main.x64.o"
		make pic +gofirst +optimize

		run "../simple_pic/services.spec"
		mergelib "../libtcg/libtcg.x64.zip

		load "bin/obj1.x64.o"
			merge
			dispatch "main" 0x01 "foo"
		
		load "bin/obj2.x64.o"
			merge
			dispatch "main" 0x02 "bar"

		load "bin/obj3.x64.o"
			merge
			dispatch "main" 0x03 "baz"

		disassemble "out.x64.txt"

		export
