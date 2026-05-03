if SERVER then
    AddCSLuaFile()
elseif CLIENT then
    SWEP.WepSelectIcon = surface.GetTextureID("weapons/vetes/stewie_lois.vtf")
    SWEP.IconOverride = "weapons/vetes/stewie_lois.vtf"
end

SWEP.PrintName = "Stewie & Lois"
SWEP.Author = "Vetes"
SWEP.Purpose = "Memes"
SWEP.Instructions = "Primary to play \"LOIS LOIS LOIS\"\nSecondary to play \"STEWIE STEWIE STEWIE\""
SWEP.ViewModel = Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = Model("models/vetes/stewie_lois_wmodel.mdl")
SWEP.Weight = 5
SWEP.Slot = 0
SWEP.SlotPos = 10
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Category = "Vetes' SWeps"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.HoldType = "normal"

SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Sound			= Sound("weapons/vetes/stewie_lois_lois_lois.mp3")
SWEP.Primary.Delay = 45

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.Sound			= Sound("weapons/vetes/lois_stewie_stewie_stewie.mp3")
SWEP.Secondary.Delay = 65

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self:DrawShadow(false)
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    if CLIENT then return end
    self:GetOwner():EmitSound(self.Primary.Sound, 60, 100, 1)
end

function SWEP:SecondaryAttack()
    self:SetNextSecondaryFire(CurTime() + self.Secondary.Delay)
    if CLIENT then return end
    self:GetOwner():EmitSound(self.Secondary.Sound, 60, 100, 1)
end

hook.Add("PlayerSwitchWeapon", "PlayerSwitchWeaponOkBoomer", function(ply, oldWep, newWep)
    if IsValid(oldWep) and oldWep:GetClass() == "weapon_vetes_stewie_lois" then
        ply:StopSound(oldWep.Primary.Sound)
        ply:StopSound(oldWep.Secondary.Sound)
        oldWep:SetNextPrimaryFire(CurTime() + 3)
        oldWep:SetNextSecondaryFire(CurTime() + 3)
    end
end)

function SWEP:DrawWorldModel()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

function SWEP:DrawWorldModelTranslucent()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end