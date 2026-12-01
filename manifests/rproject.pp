#
# Class: aptrepo::rproject
#
# This module manages R repo
#
class aptrepo::rproject {

  include apt

  apt::source { 'rproject' :
    location => 'https://cloud.r-project.org/bin/linux/debian',
    release  => "${facts['os']['distro']['codename']}-cran35/",
    repos    => '',
    #key      => { 'id' => 'E19F5F87128899B192B1A2C2AD5F960A256A04AF', 'server' => 'hkp.srce.hr', },
    key      => {
      'name'   => 'rproject.asc',
      'source' => 'https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x95C0FAF38DB3CCAD0C080A7BDC78B2DDEABC47B7',
    },
    include  => { src => false },
  }
}
