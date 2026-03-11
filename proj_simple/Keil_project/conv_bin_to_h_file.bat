@echo off
REM multiline comment
REM This tool is from https://antumdeluge.github.io/bin2header/
goto :comment
SYNOPSIS
bin2header [options] file
OPTIONS
-h, --help
Print help information & exit.

-v, --version
Print version information & exit.

-o, --output
Output file name.

-n, --hname
Header name. Default is file name with "." replaced by "_".

-s, --chunksize
Read buffer chunk size (in bytes).
Default: 1048576 (1 megabyte)

-d, --nbdata
Number of bytes to write per line.
Default: 12

-c, --datacontent
Show data content as comment.

-f, --offset
Position offset to begin reading file (in bytes).
Default: 0

-l, --length
Number of bytes to process (0 = all).
Default: 0

-p, --pack
Stored data type bit length (8/16/32).
Default: 8

-e, --swap
Set endianess to big endian for 16 & 32 bit data types.

--stdvector
Additionally store data in std::vector for C++.

--eol
Set end of line character (cr/lf/crlf).
Default: lf
:comment


REM This tool output file name in Win10 is "L".The -o option not take effect.
bin2header.exe -o fw.h -n firmware.h -d 16 -eol crlf .\output\simple.bin


REM Rename the default file "L" to customized name
mv L app_fw_bin.h

REM Move the .h file to target project
REM cp app_fw_bin.h ..\..\proj_SPI_Receiver\app_fw_bin.h

REM modify the output file name accoreding to input parameter
set newVersion=%1
set fileName=app_fw_bin.h
REM %fileName:~0,-2% 表示从 fileName 变量的第 0 个字符开始，截取到倒数第二个字符为止的子字符串。
REM 具体来说，~ 符号表示对变量进行修饰，0 表示子字符串的起始位置（从第一个字符开始），-2 表示子字符串的结束位置（倒数第二个字符）。因此，%fileName:~0,-2% 就是去掉文件名后缀 .h 的文件名部分。
set newFileName=%fileName:~0,-2%_%newVersion%%fileName:~-2%
cp app_fw_bin.h ..\..\proj_SPI_Receiver\%newFileName%