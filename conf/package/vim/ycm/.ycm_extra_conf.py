#def Settings( **kwargs ):
#  return {
#    'flags': [ '-x', 'c++', '-Wall', '-Wextra', '-Werror', '-fms-extensions', '-isystem', '/usr/include', '-isystem', '/usr/share/mingw-w64/include'],
#  }
def Settings( **kwargs ):
  return {
    'flags': [
        '-x', 'c++', '-Wall', '-Wextra', '-Werror', '-fms-extensions',
        #'-isystem', '/usr/include',
        '-isystem', '/usr/share/mingw-w64/include',
    ]
  }
