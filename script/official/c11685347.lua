--連爆魔人
--Blast Asmodian
local s,id=GetID()

function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_DAMAGE)
	e:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_QUICK_F)
	e:SetCode(EVENT_CHAINING)
	e:SetRange(LOCATION_MZONE)
	e:SetCondition(s.damcon)
	e:SetTarget(s.damtg)
	e:SetOperation(s.damop)
	c:RegisterEffect(e)
end

function s.damcon(e,tp,eg,ep,ev,re,r,rp)
	return re:IsHasType(EFFECT_TYPE_ACTIVATE)
	    and re:IsActiveType(TYPE_SPELL+TYPE_TRAP)
end

function s.damtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetTargetPlayer(1-tp)
	Duel.SetTargetParam(500)
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
end

function s.damop(e,tp,eg,ep,ev,re,r,rp)
	local p,d=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER,CHAININFO_TARGET_PARAM)
	Duel.Damage(p,d,REASON_EFFECT)
end