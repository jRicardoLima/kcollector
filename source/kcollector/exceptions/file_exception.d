module kcollector.exceptions.file_exception;

import std.exception : basicExceptionCtors;

class FileException : Exception 
{
    mixin basicExceptionCtors;
}