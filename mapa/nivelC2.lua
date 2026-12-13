return {
  version = "1.10",
  luaversion = "5.1",
  tiledversion = "1.12.2",
  class = "",
  orientation = "orthogonal",
  renderorder = "right-down",
  width = 30,
  height = 17,
  tilewidth = 8,
  tileheight = 8,
  nextlayerid = 8,
  nextobjectid = 76,
  properties = {},
  tilesets = {
    {
      name = "fondo_tileset2",
      firstgid = 1,
      class = "",
      tilewidth = 8,
      tileheight = 8,
      spacing = 0,
      margin = 0,
      columns = 12,
      image = "fondo_tileset2.png",
      imagewidth = 96,
      imageheight = 96,
      objectalignment = "unspecified",
      tilerendersize = "tile",
      fillmode = "stretch",
      tileoffset = {
        x = 0,
        y = 0
      },
      grid = {
        orientation = "orthogonal",
        width = 8,
        height = 8
      },
      properties = {},
      wangsets = {},
      tilecount = 144,
      tiles = {}
    }
  },
  layers = {
    {
      type = "tilelayer",
      x = 0,
      y = 0,
      width = 30,
      height = 17,
      id = 1,
      name = "piso",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      encoding = "lua",
      data = {
        45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 14, 14, 97, 98, 97, 75, 97, 98, 97, 98, 97, 98, 97, 98, 97, 75, 122, 122, 122, 122, 122, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 14, 14, 129, 129, 129, 129, 129, 129, 129, 75, 129, 129, 129, 129, 129, 97, 10, 10, 10, 10, 22, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 22, 22, 130, 97, 10, 10, 10, 10, 22, 127, 127, 127, 127,
        45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 46, 47, 48, 45, 22, 22, 130, 97, 33, 33, 33, 33, 33, 127, 127, 127, 127,
        64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 22, 22, 130, 97, 61, 61, 61, 61, 9, 127, 127, 127, 127,
        64, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 22, 22, 75, 97, 61, 61, 61, 61, 35, 127, 127, 127, 127,
        64, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 22, 22, 130, 97, 61, 61, 61, 61, 11, 127, 127, 127, 127,
        64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 22, 22, 130, 97, 61, 61, 61, 61, 33, 127, 127, 127, 127,
        119, 118, 118, 118, 118, 118, 118, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 130, 97, 9, 9, 9, 9, 9, 127, 127, 127, 127,
        119, 118, 118, 118, 118, 118, 118, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 130, 97, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        119, 118, 118, 57, 58, 118, 118, 141, 75, 143, 144, 141, 142, 143, 144, 141, 142, 143, 144, 130, 97, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        119, 118, 118, 69, 70, 118, 118, 97, 98, 97, 98, 75, 98, 97, 98, 75, 98, 97, 98, 75, 97, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        119, 118, 118, 118, 118, 118, 118, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127,
        119, 118, 118, 118, 118, 118, 118, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 2,
      name = "paredes",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 65,
          name = "",
          type = "",
          shape = "rectangle",
          x = 203.25,
          y = 23.8333,
          width = 35.5,
          height = 97.25,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 66,
          name = "",
          type = "",
          shape = "rectangle",
          x = 0.25,
          y = 0.25,
          width = 7.25,
          height = 77.0833,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 67,
          name = "",
          type = "",
          shape = "rectangle",
          x = 0.25,
          y = 80,
          width = 8.25,
          height = 54.5,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 68,
          name = "",
          type = "",
          shape = "rectangle",
          x = 10.5,
          y = 122.833,
          width = 228.167,
          height = 12.1667,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        },
        {
          id = 69,
          name = "",
          type = "",
          shape = "rectangle",
          x = 9,
          y = 0.5,
          width = 229.667,
          height = 20.6667,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 5,
      name = "puerta",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {
        ["destino"] = "inspiraciones"
      },
      objects = {
        {
          id = 70,
          name = "",
          type = "",
          shape = "rectangle",
          x = 25.667,
          y = 107.166,
          width = 11,
          height = 11.3333,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["destino"] = "plano"
          }
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 6,
      name = "spawn",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {
        ["desde"] = "plano"
      },
      objects = {
        {
          id = 71,
          name = "",
          type = "",
          shape = "rectangle",
          x = 40.2497,
          y = 24.417,
          width = 14,
          height = 16,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {
            ["desde"] = "presentacion1"
          }
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 7,
      name = "ficha",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 74,
          name = "nivelC2",
          type = "",
          shape = "rectangle",
          x = 177.277,
          y = 112.175,
          width = 10.6667,
          height = 11.3333,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        }
      }
    }
  }
}
