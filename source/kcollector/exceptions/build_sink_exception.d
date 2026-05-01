module kcollector.exceptions.build_sink_exception;
import std.exception : basicExceptionCtors;

class BuildSinkException : Exception
{
    mixin basicExceptionCtors;
}