const assert=require('assert');const L=require('../logic');
assert.equal(L.validCPF('529.982.247-25'),true);assert.equal(L.validCPF('111.111.111-11'),false);
assert.equal(L.maskCPF('52998224725'),'529.982.247-25');
assert.equal(L.validCNPJ('11.222.333/0001-81'),true);assert.equal(L.validCNPJ('11.222.333/0001-82'),false);
const eq=L.seedEquipments();assert.equal(eq.length,28);assert.equal(eq[27].name,'Apartamento 24');
eq[0].status='quebrado';const now=new Date();const rec=[{equipment_id:eq[1].id,technician_name:'Ana',technician_cpf:'52998224725',sector:'Recepção',created_at:now.toISOString()}];
const d=L.dashboard(eq,rec,now);assert.equal(d.maintained30,1);assert.equal(d.missing.length,27);assert.equal(d.broken.length,1);assert.equal(d.lastTechs[0].name,'Ana');
console.log('8 testes OK');
