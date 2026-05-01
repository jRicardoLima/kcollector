module kcollector.exceptions.parse_not_found;

import std.exception : basicExceptionCtors;

class ParseNotFoundException : Exception
{
    mixin basicExceptionCtors;
}