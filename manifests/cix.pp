#
# Class: aptrepo::cix
#
# This module manages CIX repo
#
# Sample Usage:
#   include aptrepo::cix
#   @param repo 
#     Use for different path
#
class aptrepo::cix (
  String $repo = 'repos'
) {
  include apt

  apt::source { 'cix':
    location => "http://cixpkg.srce.hr/${repo}/apt/debian",
    release  => $facts['os']['distro']['codename'],
    repos    => 'main',
    include  => { src => false },
    key      => {
      'name'   => 'cix.asc',
      'source' => 'http://cixpkg.srce.hr/repos/bookworm.gpg.key',
    },
  }
}
