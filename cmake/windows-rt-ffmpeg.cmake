# Acheron's Windows camera capture uses DirectShow. FFmpeg's unused Video for
# Windows input hard-imports AVICAP32.dll, which is absent on Windows RT 8.1.
set(_rt_ffmpeg_source "${CMAKE_CURRENT_SOURCE_DIR}/vendor/vcpkg/ports/ffmpeg")
set(_rt_ffmpeg_overlay "${CMAKE_CURRENT_BINARY_DIR}/rt-ffmpeg-overlay")
file(COPY "${_rt_ffmpeg_source}/" DESTINATION "${_rt_ffmpeg_overlay}")
file(READ "${_rt_ffmpeg_source}/portfile.cmake" _rt_ffmpeg_recipe)
set(_rt_ffmpeg_anchor [=[message(STATUS "Building Options: ${OPTIONS}")]=])
string(FIND "${_rt_ffmpeg_recipe}" "${_rt_ffmpeg_anchor}" _rt_ffmpeg_anchor_position)
if(_rt_ffmpeg_anchor_position EQUAL -1)
    message(FATAL_ERROR "The vcpkg FFmpeg recipe changed. Update the Windows RT input-device override.")
endif()
string(REPLACE "${_rt_ffmpeg_anchor}"
    "string(APPEND OPTIONS \" --disable-indev=vfwcap\")\n${_rt_ffmpeg_anchor}"
    _rt_ffmpeg_recipe "${_rt_ffmpeg_recipe}")
file(WRITE "${_rt_ffmpeg_overlay}/portfile.cmake" "${_rt_ffmpeg_recipe}")
list(PREPEND VCPKG_OVERLAY_PORTS "${_rt_ffmpeg_overlay}")
