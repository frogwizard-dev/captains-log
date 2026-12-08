local _, ns = ...
local L = ns.L
local UI = ns.UI

-- What's new: the patch notes FrogLib News holds (News.lua, from CHANGELOG.md), this version's on the left page
-- and the two before on the right.

local Page = { label = L["What's new"], color = { 0.20, 0.32, 0.26 }, order = 7 }
ns.Pages.news = Page

local BOLD = "|cff7a1f0d" -- the book's red accent, for the notes' bold names

local function Write(doc, title, versions, first, last)
    doc:Clear()
    if title then doc:Title(title) end
    for i = first, last do
        local paragraphs = versions[i]
        if title then doc:Heading(paragraphs.version) end
        for _, paragraph in ipairs(paragraphs) do
            if paragraph.bullet then
                doc:Text("•  " .. paragraph.text, 12, nil, nil, 8 + paragraph.indent * 14)
            else
                doc:Text(paragraph.text, 12)
            end
            doc:Gap(2)
        end
    end
    doc:Finish()
end

function Page:Build(left, right)
    local width, height = ns.Book.CONTENT_W, ns.Book.CONTENT_H
    self.subtitle = ns.Book:Header(left, L["What's new"])
    self.left = UI.Doc(left, width, height - 70)
    self.left.scroll:SetPoint("TOPLEFT", 0, -70)
    self.right = UI.Doc(right, width, height)
    self.right.scroll:SetPoint("TOPLEFT")
end

-- The notes don't change while the game runs: written the first time the page opens.
function Page:Render()
    if self.written then return end
    self.written = true
    local versions = FrogLib.News.Paragraphs("CaptainsLog", nil, BOLD)
    if not versions[1] then return end
    self.subtitle:SetText(L["Version %s"]:format(versions[1].version))
    Write(self.left, nil, versions, 1, 1)
    if versions[2] then Write(self.right, L["Before that"], versions, 2, #versions) end
end
