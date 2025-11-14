#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZTTemplate
Programa que executa template da tabela SZT - Template de exportação de registros - Integração PDV.

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZ7Template()
Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18
	If SmCanTemplate("SZ7")
		aTemplate := template()
		If !Empty(aTemplate)
			SmArrTemplate("SZ7", aTemplate)
		Endif
	EndIf
EndIf


Return .T.

Static Function template()
Local aRet       := {}

aAdd(aRet,{'Z7_COD','Z7_DESC','Z7_CONT'})
aAdd(aRet,{"000001","341 - NOME DO BANCO DESTINATARIO",""+'"'+"Banco Itau S.A."+'"'+""})
aAdd(aRet,{"000002","341 - CODIGO DO BANCO DESTINATARIO",""+'"'+"341-7"+'"'+""})
aAdd(aRet,{"000003",""+'"'+"(=) VALOR DO DOCUMENTO"+'"'+"","PadL(Transform(SE1->E1_SALDO,PesqPict("+'"'+"SE1"+'"'+","+'"'+"E1_SALDO"+'"'+")),25)"})
aAdd(aRet,{"000004","SACADO/AVALISTA COM CNPJ","SE1->E1_SACADO+"+'"'+"     "+'"'+"+SE1->E1_CGC"})
aAdd(aRet,{"000005","DATA DO DOCUMENTO","SubStr(DTOS(SE1->E1_EMISSAO),7,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(SE1->E1_EMISSAO),5,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(SE1->E1_EMISSAO),1,4)"})
aAdd(aRet,{"000006","NUMERO DO DOCUMENTO","SE1->E1_NUM+IIF(ALLTRIM(SE1->E1_PARCELA)="+'"'+""+'"'+","+'"'+""+'"'+","+'"'+" / "+'"'+"+SE1->E1_PARCELA)"})
aAdd(aRet,{"000007","341 - CARTEIRA",""+'"'+"109"+'"'+""})
aAdd(aRet,{"000008","ESPECIE DOCUMENTO","IIF(SE1->E1_ESPEC="+'"'+"12"+'"'+","+'"'+"NP"+'"'+",IIF(SE1->E1_ESPEC="+'"'+"04"+'"'+","+'"'+"DS"+'"'+",IIF(SE1->E1_ESPEC="+'"'+"17"+'"'+","+'"'+"RC"+'"'+",IIF(SE1->E1_ESPEC="+'"'+"97"+'"'+","+'"'+"CH"+'"'+","+'"'+"DM"+'"'+"))))"})
aAdd(aRet,{"000009","341 - AGENCIA / CODIGO CEDENTE","StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+"+'"'+"/"+'"'+"+StrZero(Val(SubStr(SE1->E1_CONTA,1,5)),5)+"+'"'+"-"+'"'+"+ALLTRIM(POSICIONE("+'"'+"SA6"+'"'+",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"+'"'+"A6_DVCTA"+'"'+"))"})
aAdd(aRet,{"000010","341 - NOSSO NUMERO",""+'"'+"109/"+'"'+"+SubStr(SE1->E1_NUMBCO,8,15)+"+'"'+"-"+'"'+"+MODULO10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"+'"'+"109"+'"'+"+SubStr(SE1->E1_NUMBCO,8,15))"})
aAdd(aRet,{"000011","341 - VALOR DO DOCUMENTO","IIF(SE1->E1_VLRABAT=0,ALLTRIM(Transform(SE1->E1_SALDO, "+'"'+"@E 999,999.99"+'"'+")),ALLTRIM(Transform(((SE1->E1_SALDO)-(SE1->E1_VLRABAT)), "+'"'+"@E 999,999.99"+'"'+")))"})
aAdd(aRet,{"000012","DATA VENCIMENTO","SubStr(DTOS(SE1->E1_VENCREA),7,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(SE1->E1_VENCREA),5,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(SE1->E1_VENCREA),1,4)"})
aAdd(aRet,{"000013","DATA PROCESSAMENTO","SubStr(DTOS(Date()),7,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(Date()),5,2)+"+'"'+"/"+'"'+"+SubStr(DTOS(Date()),1,4)"})
aAdd(aRet,{"000014","RAZAO SOCIAL","SmCfgCnab("+'"'+"NOMEMP"+'"'+")"})
aAdd(aRet,{"000015","341 - CNPJ",""+'"'+"CNPJ: "+'"'+"+SmCfgCnab("+'"'+"CGCFIL"+'"'+")"})
aAdd(aRet,{"000016","ESPECIE","IIF(SE1->E1_MOEDA=="+'"'+"1"+'"'+",GetMv("+'"'+"MV_SIMB1"+'"'+"),IIF(SE1->E1_MOEDA =="+'"'+"2"+'"'+",GetMv("+'"'+"MV_SIMB2"+'"'+"),IIF(SE1->E1_MOEDA=="+'"'+"3"+'"'+",GetMv("+'"'+"MV_SIMB3"+'"'+"),IIF(SE1->E1_MOEDA=="+'"'+"4"+'"'+",GetMv("+'"'+"MV_MOEDA4"+'"'+"),GetMv("+'"'+"MV_MOEDA5"+'"'+")))))"})
aAdd(aRet,{"000017","341 - INSTRUCAO 1","Instr34101()"})
aAdd(aRet,{"000018","341 - INSTRUCAO 2","Instr34102()"})
aAdd(aRet,{"000019","341 - INSTRUCAO 3","Instr34103()"})
aAdd(aRet,{"000020","341 - INSTRUCAO 4","Instr34104()"})
aAdd(aRet,{"000021","RAZAO SOCIAL SACADO","SE1->E1_NOME"})
aAdd(aRet,{"000022","CNPJ SACADO",""+'"'+"CNPJ/CPF: "+'"'+"+SA1->A1_CGC"})
aAdd(aRet,{"000023","ENDERECO SACADO","SA1->A1_END"})
aAdd(aRet,{"000024","CEP/MUNICIPIO/ESTADO SACADO","SA1->(Transform(A1_CEP,"+'"'+"@R 99999-999"+'"'+")+"+'"'+"  "+'"'+"+AllTrim(A1_MUN)+"+'"'+"-"+'"'+"+A1_EST)"})
aAdd(aRet,{"000025","SACADOR/AVALISTA","SE1->E1_SACADO"})
aAdd(aRet,{"000026","MENSAGEM","{SE1->E1_MSGFCOM,125,8}"})
aAdd(aRet,{"000027","LINHA(103)","Replicate("+'"'+"_ "+'"'+",103)"})
aAdd(aRet,{"000028","CNPJ SACADO","SE1->E1_CGC"})
aAdd(aRet,{"000029","MENSAGEM SACADO","{SE1->E1_MSGSAC,125,8}"})
aAdd(aRet,{"000030","341 - (-) DESCONTOS/ABATIMENTO","IIF(SE1->E1_VLRABAT=0,"+'"'+" "+'"'+",PadL(Transform(SE1->E1_VLRABAT,PesqPict("+'"'+"SE1"+'"'+","+'"'+"E1_VLRABAT"+'"'+")),25))"})
aAdd(aRet,{"000031","341 - (=) VALOR COBRADO","IIF(SE1->E1_VLRABAT=0,"+'"'+" "+'"'+",Transform(((SE1->E1_SALDO)-(SE1->E1_VLRABAT)), "+'"'+"@E 999,999.99"+'"'+"))"})
aAdd(aRet,{"000032","341 - LINHA DIGITAVEL","NRO341LD()"})
aAdd(aRet,{"000033","341 - CODIGO DE BARRAS","NRO341CB()"})

Return aRet