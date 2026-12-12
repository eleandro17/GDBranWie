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
  nextlayerid = 9,
  nextobjectid = 78,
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
    },
    {
      name = "detalles",
      firstgid = 145,
      class = "",
      tilewidth = 8,
      tileheight = 8,
      spacing = 0,
      margin = 0,
      columns = 12,
      image = "detalles.png",
      imagewidth = 96,
      imageheight = 96,
      transparentcolor = "#000000",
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
        114, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 11,
        135, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 11,
        114, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 11,
        135, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 2147483868, 2147483867, 2147483866, 219, 218, 219, 220, 84, 11,
        114, 84, 84, 84, 84, 84, 84, 84, 97, 97, 97, 97, 97, 84, 84, 84, 84, 84, 84, 84, 84, 2147483880, 2147483879, 2147483878, 229, 230, 231, 232, 84, 11,
        135, 84, 84, 84, 84, 84, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 84, 84, 84, 84, 84, 2147483892, 2147483891, 2147483890, 227, 242, 243, 244, 84, 11,
        114, 84, 84, 84, 84, 97, 97, 129, 130, 131, 132, 129, 130, 131, 132, 97, 84, 84, 84, 84, 84, 2147483904, 2147483903, 2147483902, 227, 254, 255, 256, 84, 11,
        135, 84, 84, 84, 84, 97, 97, 141, 142, 143, 144, 141, 142, 143, 144, 97, 97, 97, 84, 84, 84, 84, 84, 84, 221, 222, 84, 84, 84, 11,
        114, 84, 84, 84, 97, 97, 129, 130, 131, 132, 91, 118, 91, 129, 130, 131, 132, 97, 84, 84, 84, 84, 84, 84, 233, 234, 84, 84, 84, 11,
        135, 84, 84, 84, 83, 83, 141, 142, 112, 144, 118, 91, 118, 141, 112, 143, 144, 83, 84, 84, 84, 84, 84, 84, 84, 84, 22, 22, 84, 11,
        114, 84, 84, 84, 83, 83, 83, 83, 83, 112, 91, 118, 91, 112, 83, 83, 83, 83, 83, 84, 84, 84, 84, 84, 84, 22, 83, 83, 22, 22,
        135, 84, 84, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 80, 81, 82, 83, 84, 84, 84, 84, 84, 84, 83, 83, 83, 83, 22,
        114, 84, 84, 83, 83, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 92, 93, 94, 95, 84, 84, 84, 84, 84, 84, 83, 59, 60, 83, 22,
        135, 84, 84, 83, 83, 134, 134, 134, 134, 134, 134, 134, 134, 134, 134, 104, 105, 106, 107, 84, 84, 84, 84, 84, 84, 83, 71, 72, 83, 22,
        114, 84, 84, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 114, 116, 117, 83, 119, 84, 84, 84, 84, 84, 84, 83, 83, 83, 83, 22,
        135, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 83, 83, 84, 22,
        114, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 35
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
          x = 232.25,
          y = 1.5,
          width = 7.5,
          height = 134.25,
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
          width = 9.25,
          height = 135.083,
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
          y = 128.5,
          width = 220.5,
          height = 6.5,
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
          width = 222,
          height = 26.3333,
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
      properties = {},
      objects = {
        {
          id = 70,
          name = "",
          type = "",
          shape = "rectangle",
          x = 208,
          y = 95.8337,
          width = 15,
          height = 16,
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
      properties = {},
      objects = {
        {
          id = 71,
          name = "",
          type = "",
          shape = "rectangle",
          x = 26.5,
          y = 99.9997,
          width = 8,
          height = 8,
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
      id = 8,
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
          id = 76,
          name = "publico",
          type = "",
          shape = "rectangle",
          x = 175.024,
          y = 60.6983,
          width = 8,
          height = 8,
          rotation = 0,
          opacity = 1,
          visible = true,
          properties = {}
        }
      }
    }
  }
}
