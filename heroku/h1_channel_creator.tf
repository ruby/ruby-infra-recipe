resource "heroku_app" "h1_channel_creator" {
  name   = "h1-channel-creator"
  region = "us"
  stack  = "heroku-24"

  buildpacks = ["heroku/ruby"]

  organization {
    name = "ruby-core"
  }
}

# The app dropped its web process, and refreshing a formation that no longer
# exists fails, so forget it instead of destroying it.
removed {
  from = heroku_formation.h1_channel_creator_web

  lifecycle {
    destroy = false
  }
}

import {
  to = heroku_formation.h1_channel_creator_worker
  id = "h1-channel-creator:worker"
}

resource "heroku_formation" "h1_channel_creator_worker" {
  app_id   = heroku_app.h1_channel_creator.id
  type     = "worker"
  quantity = 1
  size     = "standard-1x"
}
