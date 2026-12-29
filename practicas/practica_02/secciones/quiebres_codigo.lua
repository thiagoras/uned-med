-- Filtro editorial para la Práctica 2:
-- 1) Permite cortes visuales en rutas y hashes largos en PDF.
-- 2) Normaliza menciones editoriales de "Agy" a "Antigravity".
-- 3) Marca como no listados los encabezados internos del Anexo B para mantener
--    el índice principal limpio (solo nivel 1 del documento).

local en_anexo_b = false

function Header(el)
  local texto = pandoc.utils.stringify(el.content)
  if el.level == 1 and texto:match('^Anexo B') then
    en_anexo_b = true
    return nil
  end
  if en_anexo_b then
    el.classes:insert('unnumbered')
    el.classes:insert('unlisted')
    return el
  end
  return nil
end

function Code(el)
  if FORMAT ~= 'latex' or #el.text <= 30 or el.text:find('[^%g%s]') then
    return nil
  end
  local partes = {}
  for i = 1, #el.text, 10 do
    if i > 1 then table.insert(partes, pandoc.RawInline('latex', '\\allowbreak{}')) end
    table.insert(partes, pandoc.Code(el.text:sub(i, i + 9), el.attr))
  end
  return partes
end

function Str(el)
  local texto = el.text:gsub('%f[%a]Agy%f[%A]', 'Antigravity')
  if texto ~= el.text then return pandoc.Str(texto) end
  return nil
end

return {{traverse = 'topdown', Header = Header, Code = Code, Str = Str,
         BlockQuote = function(el) return el, false end}}
