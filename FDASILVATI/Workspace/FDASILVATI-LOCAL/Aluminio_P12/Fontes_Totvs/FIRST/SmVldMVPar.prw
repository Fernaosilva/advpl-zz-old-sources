#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmVldMVPar()
Local aRet := { Array(#), Array(#)} //Posição 1: fields; 2: grids
Local aSimNao := {"S=Sim", "N=Não"}
Local aSim1Nao2 := {"1=Sim", "2=Não"}
Local aMV
Local aAux

//FIELDS
/*
aMV[#"TYPE"]
aMV[#"SIZE"]
aMV[#"DECIMALS"]
aMV[#"VALID"]
aMV[#"WHEN"]
aMV[#"VALUES"]
aMV[#"REQUIRED"]
aMV[#"INIT"]
aMV[#"HELP"]
aMV[#"PICTVAR"]
aMV[#"LOOKUP"]
aMV[#"CANCHANGE"]
aMV[#"COMBOVALUES"]
aMV[#"TOOLTIP"]
*/
//----------------------------------------
//MV_SIMPLES
aRet[1][#"MV_SIMPLES"] := aMV := Array(#)
aMV[#"TITLE"] := "Sua empresa é simples nacional?"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := aSimNao
aMV[#"TOOLTIP"] := "Empresa optante pelo SIMPLES"

//MV_INCECUL
aRet[1][#"MV_INCECUL"] := aMV := Array(#)
aMV[#"TITLE"] := "Sua empresa é incentivadora cultural?"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := aSim1Nao2
aMV[#"TOOLTIP"] := "Empresa optante pela lei de incentivo a cultura"

//MV_REGIESP
aRet[1][#"MV_REGIESP"] := aMV := Array(#)
aMV[#"TITLE"] := "Regime Especial de Tributacao"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := {"1=Microempresa Municipal","2=Estimativa","3=Sociedade de Profissionais","4=Cooperativa","5=Microempresário Individual (MEI)","6=Microempresário e Empresa de Pequeno Porte (ME EPP)"}
aMV[#"TOOLTIP"] := "Regime Especial de Tributacao da empresa"

//MV_HRVERAO
aRet[1][#"MV_HRVERAO"] := aMV := Array(#)
aMV[#"TITLE"] := "Indica se haverá ajuste automático de horário de verão."
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := aSim1Nao2
aMV[#"TOOLTIP"] := "Ajuste automático do Horário de Verão"

//MV_ALICMSN
aRet[1][#"MV_ALICMSN"] := aMV := Array(#)
aMV[#"TITLE"] := "Alíquota do simples nacional"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2


//MV_ALIQISS
aRet[1][#"MV_ALIQISS"] := aMV := Array(#)
aMV[#"TITLE"] := "Aliquota de ISS interna de acordo com o municipio da empresa."
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2

//MV_ALIQIRR
aRet[1][#"MV_ALIQIRR"] := aMV := Array(#)
aMV[#"TITLE"] := "Aliquota de IRRF."
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2
	
//MV_ALIQINSS
aRet[1][#"MV_ALIQINS"] := aMV := Array(#)
aMV[#"TITLE"] := "Aliquota de INSS"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2

//MV_ALIQCSLL
aRet[1][#"MV_ALIQCSL"] := aMV := Array(#)
aMV[#"TITLE"] := "Aliquota de CSLL"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2

//MV_MENPADE
aRet[1][#"MV_MENPADE"] := aMV := Array(#)
aMV[#"TITLE"] := "Mensagem padrão do pedido de compra"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 150

//MV_NFELIMI
aRet[1][#"MV_NFELIMI"] := aMV := Array(#)
aMV[#"TITLE"] := "Cota de envio de NFe"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 6
aMV[#"TOOLTIP"] := "Informe aqui a cota de envio contratada, para o Sistema avisar quando estiver próximo de atingí-la"

//MV_TXPIS
aRet[1][#"MV_TXPIS"] := aMV := Array(#)
aMV[#"TITLE"] := "Alíquota do PIS/PASEP"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2

//MV_TXCOFIN
aRet[1][#"MV_TXCOFIN"] := aMV := Array(#)
aMV[#"TITLE"] := "Alíquota do COFINS"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"DECIMALS"] := 2

//MV_UTC
aRet[1][#"MV_UTC"] := aMV := Array(#)
aMV[#"TITLE"] := "Qual o seu fuso-horário?"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := {"2=UTC -02:00", "3=UTC -03:00", "4=UTC -04:00", "5=UTC -05:00"}

//MV_REGESIM
aRet[1][#"MV_REGESIM"] := aMV := Array(#)
aMV[#"TITLE"] := "Habilitar registro simplificado de MT"
aMV[#"TYPE"] := "L"
aMV[#"SIZE"] := 1

//MV_PVSALDO
aRet[1][#"MV_PVSALDO"] := aMV := Array(#)
aMV[#"TITLE"] := "Saldo em estoque exibido no pedido de venda"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := {"1=Saldo Atual", "2=Saldo Atual - Empenho", "3= Valida Saldo Atual - Empenho"}
aMV[#"TOOLTIP"] := "Utiliza saldo em estoque no pedido de venda"

//MV_QATUPV
aRet[1][#"MV_QATUPV"] := aMV := Array(#)
aMV[#"TITLE"] := "Determina se o Saldo em Estoque estará atualizado ao alterar/vizualizar o pedido de venda"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1

//MV_SPEDURL
aRet[1][#"MV_SPEDURL"] := aMV := Array(#)
aMV[#"TITLE"] := "URL SPED NFe"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 65

//PARÂMETROS DE NFS-e
//MV_NFESERV
aRet[1][#"MV_NFESERV"] := aMV := Array(#)
aMV[#"TITLE"] := "Tipo de mensagem"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := {"1=Desc. Serv", "2=Desc.Serv+Msg NF", "3=Desc.Serv+Imp+Msg NF", "4=Desc.Prod", "5=Desc.Prod+Imp+Msg NF", "6=Msg NF+Imp", "7=Desc.Prod+Desc.Aux+Msg NF"}
aMV[#"TOOLTIP"] := "Tipo de mensagem a ser exibida na NFS-e"

//MV_LAYNFSE
aRet[1][#"MV_LAYNFSE"] := aMV := Array(#)
aMV[#"TITLE"] := "Tipo de layout"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 3
aMV[#"COMBOVALUES"] := {"001=DSFNET", "002=ABRASF - WebIss", "003=Egoverne", "004=ISSWEB", "101=ABRASF - Publica", "102=XML"}
aMV[#"TOOLTIP"] := "Tipo de layout utilizado na NFS-e"

//MV_NFSEMOD
aRet[1][#"MV_NFSEMOD"] := aMV := Array(#)
aMV[#"TITLE"] := "Novo modelo único de XML"
aMV[#"TYPE"] := "L"
aMV[#"SIZE"] := 1
aMV[#"COMBOVALUES"] := {"001=DSFNET", "002=ABRASF - WebIss", "003=Egoverne", "004=ISSWEB", "101=ABRASF - Publica", "102=XML"}
aMV[#"TOOLTIP"] := "Informe se será utilizado o novo modelo único de XML a ser enviado ao TSS para NFS-e"

//GRIDS
/*
Para criar a tabela:
aAux[#"LOAD"] //Regra para transformar o parâmetro em array de linhas
aAux[#"COMMIT"]//Regra para transformar a array de linhas em string
aAux[#"TITLE"] //Título da grid
aAux[#"NOINSERT"] //Setar como .t. para bloquear a inclusão na grid
aAux[#"NODELETE"] //Setar como .t. para bloquear a exclusão na grid

aMV[#"TYPE"]
aMV[#"SIZE"]
aMV[#"DECIMALS"]
aMV[#"VALID"]
aMV[#"WHEN"]
aMV[#"VALUES"]
aMV[#"REQUIRED"]
aMV[#"INIT"]
aMV[#"HELP"]
aMV[#"PICTVAR"]
aMV[#"LOOKUP"]
aMV[#"CANCHANGE"]
*/
//----------------------------------------
//MV_NUMNF
aRet[2][#"MV_NUMNF"] := aAux := Array(#)
aAux[#"LOAD"] := {|cInfo| SmSplit(Alltrim(cInfo), ";",, {|cLine| Split(cLine, "=",, {|cInfo| Alltrim(cInfo)})})}
aAux[#"COMMIT"] := {|aInfo| Join(aInfo, ";", {|aLine| Join(aLine, "=", {|cField| Alltrim(cField)})}) }
aAux[#"TITLE"] := "Sequências de notas fiscais"

aAux[#"SERIE"] := aMV := Array(#)
aMV[#"TITLE"] := "Série"
aMV[#"TYPE"] := "C"
aMV[#"PICTURE"] := "@!"
aMV[#"SIZE"] := 3

aAux[#"NUMERO"] := aMV := Array(#)
aMV[#"TITLE"] := "Número da nota"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 9
aMV[#"PICTURE"] := "999999999"

//MV_ESTICM
aRet[2][#"MV_ESTICM"] := aAux := Array(#)
aAux[#"LOAD"] := {|cInfo| EstIcmAli(cInfo)}
aAux[#"COMMIT"] := {|aInfo| Join(aInfo, "", {|aLine| aLine[1] + Padl(aLine[2], 2, "0")}) }
aAux[#"TITLE"] := "Alíquotas de ICMS por UF"
aAux[#"NOINSERT"] := .T.
aAux[#"NODELETE"] := .T.

aAux[#"UF"] := aMV := Array(#)
aMV[#"TITLE"] := "UF"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 2
aMV[#"LOOKUP"] := "SA8"
aMV[#"CANCHANGE"] := .F.

aAux[#"ALIQ"] := aMV := Array(#)
aMV[#"TITLE"] := "Alíquota"
aMV[#"TYPE"] := "N"
aMV[#"SIZE"] := 5
aMV[#"PICTURE"] := "@!"
aMV[#"PICTURE"] := "99.99"

//MV_SUBTRIB
aRet[2][#"MV_SUBTRIB"] := aAux := Array(#)
aAux[#"LOAD"] := {|cInfo| SmSplit(Alltrim(cInfo), "/",, {|cLine| {Left(cLine, 2), Alltrim(SubStr(cLine, 3)) }})}
aAux[#"COMMIT"] := {|aInfo| Join(aInfo, "/", {|aLine| aLine[1] + Alltrim(aLine[2])}) }
aAux[#"TITLE"] := "IE para operações de ST com outras UF"

aAux[#"UF"] := aMV := Array(#)
aMV[#"TITLE"] := "UF"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 2
aMV[#"PICTURE"] := "@!"
aMV[#"LOOKUP"] := "SA8"

aAux[#"IE"] := aMV := Array(#)
aMV[#"TITLE"] := "Inscrição Estadual"
aMV[#"TYPE"] := "C"
aMV[#"SIZE"] := 18
aMV[#"PICTURE"] := "@!"

Return aRet
