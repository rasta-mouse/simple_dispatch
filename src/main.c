#include <windows.h>
#include "tcg.h"

FARPROC __dispatch_main( DWORD id );

PICOMAIN_FUNC __attribute__ ((noinline)) get_func( DWORD id ) {
	return ( PICOMAIN_FUNC )( __dispatch_main( id ));
}

void go( )
{
	PICOMAIN_FUNC foo = get_func( 0x01 );
	foo( NULL );

	PICOMAIN_FUNC bar = get_func( 0x02 );
	bar( NULL );

	PICOMAIN_FUNC baz = get_func( 0x03 );
	baz( NULL );
}
