#
# Class: aptrepo::cran
#
# This module manages CRAN repo
#
# Sample Usage:
#   include aptrepo::cran
#
class aptrepo::cran {
  include apt

  apt::source { 'cran':
    location => 'https://cloud.r-project.org/bin/linux/debian',
    release  => "${facts['os']['distro']['codename']}-cran40/",
    key      => {
      'name'   => 'cran.asc',
      'source' => 'https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xBA4EE5DE858FFFA7CFD8563908FC7B745769E9E4',
    },
    include  => { src => true },
  }
}
