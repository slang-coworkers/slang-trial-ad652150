//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):
// a `throw` statement must be terminated by a semicolon,
// like every other simple statement

enum MyError
{
    Negative = 0x10
}

int f(int n) throws MyError
{
    if (n < 0) throw MyError.Negative

    return n;
/*CHECK:
    ^^^^^^ unexpected token
    ^^^^^^ unexpected identifier, expected ';'
*/
}
