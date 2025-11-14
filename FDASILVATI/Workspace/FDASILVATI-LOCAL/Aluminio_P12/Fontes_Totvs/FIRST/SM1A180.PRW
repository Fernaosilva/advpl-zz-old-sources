#INCLUDE "sm1a180.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1A180  ³ Autor ³ Marcelo Custodio      ³ Data ³ 03-07-2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao dos Ramos de atividade                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1A180()
Local aRotina := menudef()

Return MBrowse("ST3",STR0001,aRotina) //"Ramo de Atividade"

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0003, "AxPesqui",1}) //"Pesquisar"
Aadd(aRotina,{STR0004, "AxPrepare",2})//"Visualizar"
Aadd(aRotina,{STR0005, "AxPrepare",3})//"Incluir"
Aadd(aRotina,{STR0006, "AxPrepare",4})//"Alterar"
Aadd(aRotina,{STR0007, "M1A180Exc",5})//"Excluir"
Aadd(aRotina,{STR0008, "AxPrint",7})  //"Imprimir"

return aRotina

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A060Exc³ Autor ³ Edson Maricate         ³ Data ³23.01.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Exclusao do cadastro de Ramo de Atividade       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2A180Exc(ExpC1,ExpC1,ExpN2)		          					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo						      			  ³±±
±±³			 ³ ExpC1 = Titulo da rotina   								        ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1A180Exc(cAlias,cTitle,nOpcx)
                                       
If SmCanDel(.T.,{	{"SA1",1,.F.,{|| ST3->T3_CODIGO == SA1->A1_RAMOATV }}},ST3->T3_CODIGO,"ST3")
	AxPrepare(cAlias,cTitle,5)
EndIf

Return 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ChkRMO   ³ Autor ³ Marcelo Custodio       ³ Data ³03.07.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de geracao dos valores padrao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ChkRMO()                                  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkRMO()
	/*dbSelectArea("ST3")
	DbSetOrder(1)
	If !dbSeek(xFilial("ST3") + "000098")
		ProcChkRMO()
	EndIf*/
Return

Function ProcChkRMO()

Local aRmo	:= {}
Local nX	:= 0

dbSelectArea("SFF")
DbSetOrder(1)

aAdd(aRmo,{"000001",STR0009 })//"Industria Quimica/Resinas/Tintas/Sinteticos"
aAdd(aRmo,{"000002",STR0010 })//"Industria Faramaceutica/Veterinaria"
aAdd(aRmo,{"000003",STR0011 })//"Industria Refino Petroleo/Destilacao Alcool"
aAdd(aRmo,{"000004",STR0012 })//"Industria Plasticos"
aAdd(aRmo,{"000005",STR0013 })//"Industria Textil"
aAdd(aRmo,{"000006",STR0014 })//"Industria Vestuario/Confeccoes"
aAdd(aRmo,{"000007",STR0015 })//"Industria Informatica"
aAdd(aRmo,{"000008",STR0016 })//"Industria Nautica"
aAdd(aRmo,{"000009",STR0017 })//"Frigorificos"
aAdd(aRmo,{"000010",STR0018 })//"Industria Laticinios"
aAdd(aRmo,{"000011",STR0019 })//"Industria Alimentos"
aAdd(aRmo,{"000012",STR0020 })//"Industria Bebidas"
aAdd(aRmo,{"000013",STR0021 })//"Industria Fumo"
aAdd(aRmo,{"000014",STR0022 })//"Editora/Grafica"
aAdd(aRmo,{"000015",STR0023 })//"Industria Cine/Foto/Som"
aAdd(aRmo,{"000016",STR0024 })//"Industria Calcados"
aAdd(aRmo,{"000017",STR0025 })//"Industria Construcao"
aAdd(aRmo,{"000018",STR0026 })//"Industria Diversa"
aAdd(aRmo,{"000019",STR0027 })//"Industria Vidro"
aAdd(aRmo,{"000020",STR0028 })//"Industria Ceramica/Cimento/Amianto"
aAdd(aRmo,{"000021",STR0029 })//"Industria Metalurgia/Fundicao/Siderurgia"
aAdd(aRmo,{"000022",STR0030 })//"Industria Maquinas/Equipamentos/Veiculos"
aAdd(aRmo,{"000023",STR0031 })//"Industria Eletro-Eletronica"
aAdd(aRmo,{"000024",STR0032 })//"Industria Autopecas e Componentes"
aAdd(aRmo,{"000025",STR0033 })//"Industria Madeireira/Serraria"
aAdd(aRmo,{"000026",STR0034 })//"Industria Moveleira"
aAdd(aRmo,{"000027",STR0035 })//"Industria Papel/Celulose"
aAdd(aRmo,{"000028",STR0036 })//"Industria Borracha"
aAdd(aRmo,{"000029",STR0037 })//"Industria Couros/Peles"
aAdd(aRmo,{"000030",STR0038 })//"Extracao Minerais"
aAdd(aRmo,{"000031",STR0039 })//"Agropecuaria/Agricultura/Avicultura"
aAdd(aRmo,{"000032",STR0040 })//"Pesca"
aAdd(aRmo,{"000033",STR0041 })//"Supermercado"
aAdd(aRmo,{"000034",STR0042 })//"Varejo Material Construcao"
aAdd(aRmo,{"000035",STR0043 })//"Magazine/Lojas de Departamento"
aAdd(aRmo,{"000036",STR0044 })//"Varejo Informatica"
aAdd(aRmo,{"000037",STR0045 })//"Varejo Geral"
aAdd(aRmo,{"000038",STR0046 })//"Distribuidor Alimenticios/Bebidas/Fumo"
aAdd(aRmo,{"000039",STR0047 })//"Distribuidor Farmaceuticos/Cosmeticos"
aAdd(aRmo,{"000040",STR0048 })//"Distribuidor Maquinas/Equipamentos/Veiculos"
aAdd(aRmo,{"000041",STR0049 })//"Distribuidor Quimico/Derivados Petroleo"
aAdd(aRmo,{"000042",STR0050 })//"Distribuidor Diversos"
aAdd(aRmo,{"000043",STR0051 })//"Importacao e Exportacao"
aAdd(aRmo,{"000044",STR0052 })//"Transportadora"
aAdd(aRmo,{"000045",STR0053 })//"Servico Telecomunicacoes"
aAdd(aRmo,{"000046",STR0054 })//"Hoteis e Restaurantes"
aAdd(aRmo,{"000047",STR0055 })//"Servicos Manutencao e Instalacao"
aAdd(aRmo,{"000048",STR0056 })//"Servicos Pessoais"
aAdd(aRmo,{"000049",STR0057 })//"Radio/Tv/Diversao"
aAdd(aRmo,{"000050",STR0058 })//"Servicos Consultoria/Contabilidade"
aAdd(aRmo,{"000051",STR0059 })//"Servicos Publicidade/Promocao/Comunicacao"
aAdd(aRmo,{"000052",STR0060 })//"Empreendimentos Imobiliarios"
aAdd(aRmo,{"000053",STR0061 })//"Servicos de Informatica"
aAdd(aRmo,{"000054",STR0062 })//"Comunitarios e Sociais"
aAdd(aRmo,{"000055",STR0063 })//"Igreja e Congregacoes"
aAdd(aRmo,{"000056",STR0064 })//"Administracao Publica/Cartorios"
aAdd(aRmo,{"000057",STR0065 })//"Hospital e Assistencia Medica"
aAdd(aRmo,{"000058",STR0066 })//"Instituicoes Financeiras"
aAdd(aRmo,{"000059",STR0067 })//"Ensino"
aAdd(aRmo,{"000060",STR0068 })//"Servicos de Eletricidade/Gas/Agua"
aAdd(aRmo,{"000061",STR0069 })//"Funcionario"
aAdd(aRmo,{"000062",STR0070 })//"Outros"
aAdd(aRmo,{"000064",STR0072 })//"Rede de Concessionarias"
aAdd(aRmo,{"000065",STR0073 })//"Cooperativa"
aAdd(aRmo,{"000066",STR0074 })//"Fornecedor Principal"
aAdd(aRmo,{"000067",STR0075 })//"Empresa de Onibus"
aAdd(aRmo,{"000068",STR0076 })//"Fornecedor Secundario"
aAdd(aRmo,{"000069",STR0077 })//"Industria"
aAdd(aRmo,{"000070",STR0078 })//"Transportador Autonomo"
aAdd(aRmo,{"000071",STR0079 })//"Comercio"
aAdd(aRmo,{"000072",STR0080 })//"Oficina Especializada"
aAdd(aRmo,{"000073",STR0081 })//"Prestador de Servico"
aAdd(aRmo,{"000074",STR0082 })//"Orgao do Governo"
aAdd(aRmo,{"000075",STR0083 })//"Frotista"
aAdd(aRmo,{"000076",STR0084 })//"Motorista"
aAdd(aRmo,{"000077",STR0085 })//"Profissional Liberal"
aAdd(aRmo,{"000078",STR0086 })//"Imposto / Encargo"
aAdd(aRmo,{"000079",STR0087 })//"Consumidor"
aAdd(aRmo,{"000080",STR0088 })//"Loja de Peca"
aAdd(aRmo,{"000081",STR0089 })//"Auto Escola"
aAdd(aRmo,{"000082",STR0090 })//"Retifica"
aAdd(aRmo,{"000083",STR0091 })//"Companhia de Seguros"
aAdd(aRmo,{"000084",STR0092 })//"Usina"
aAdd(aRmo,{"000085",STR0093 })//"Revendedor"
aAdd(aRmo,{"000086",STR0094 })//"Advogado"
aAdd(aRmo,{"000087",STR0095 })//"Administrador"
aAdd(aRmo,{"000088",STR0096 })//"Economista"
aAdd(aRmo,{"000089",STR0097 })//"Medico"
aAdd(aRmo,{"000090",STR0098 })//"Engenheiro"
aAdd(aRmo,{"000091",STR0099 })//"Dentista"
aAdd(aRmo,{"000092",STR00100})//"Transportador Gr/Bas"
aAdd(aRmo,{"000093",STR00101})//"Transportador Equipamento Especial"
aAdd(aRmo,{"000094",STR00102})//"Transportador Carga Seca"
aAdd(aRmo,{"000095",STR00103})//"Transportador Frigorifico"
aAdd(aRmo,{"000096",STR00104})//"Transportador Cana"
aAdd(aRmo,{"000097",STR00105})//"Transportador Liquido"
aAdd(aRmo,{"000098",STR00106})//"Montadora"

For nX := 1 to len(aRmo)
	If !dbSeek(xFilial("SFF") + aRmo[nX][1])
		RecLock("ST3",.T.)    
		ST3->T3_FILIAL	:= xFilial("ST3")
		ST3->T3_CODIGO	:= aRmo[nX][1]
		ST3->T3_DESCRI	:= aRmo[nX][2]
		MsUnlock()
	EndIf
Next

Return