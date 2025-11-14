#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ uDclEs05  ³ Autor ³ Materiais          ³ Data ³ 15/01/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Funcao Update para geracao de Helps de Campo - DCL-EST     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function uDclEs05()

Local aSay      := {}
Local aButton   := {}
Local aMarcadas := {}
Local cTitulo   := "ATUALIZAÇÃO DE HELP DE CAMPO - DCL-EST"
Local cDesc1    := "Esta rotina tem como objetivo fazer a atualização dos Helps de Campo do Ambiente."
Local cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local cDesc3    := "usuários ou jobs utilizando o sistema. É extremamente recomendavel que se faça um"
Local cDesc4    := "BACKUP dos ARQUIVOS DE HELP (SIGAHLP.HLP) antes desta atualização, para que caso"
Local cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
Local lOk       := .T.

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd(aSay, cDesc1)
aAdd(aSay, cDesc2)
aAdd(aSay, cDesc3)
aAdd(aSay, cDesc4)
aAdd(aSay, cDesc5)

// Botoes Tela Inicial
aAdd(aButton, {1,.T.,{|| lOk := .T., FechaBatch()}})
aAdd(aButton, {2,.T.,{|| lOk := .F., FechaBatch()}})

FormBatch(cTitulo,aSay,aButton)

If lOk
	If MsgNoYes( "Confirma a atualização dos helps de campo?", cTitulo )
		oProcess := MsNewProcess():New( { | lEnd | UDCLEPutH() }, "Atualizando", "Aguarde, atualizando os Help's de Campo...", .F. )
		oProcess:Activate()
		MsgInfo("A atualização realizada com sucesso.", "UPDDCL5")
		dbCloseAll()
	Else
		MsgStop("A atualização não realizada.", "UPDDCL5")
	EndIf
EndIf
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ UDCLEPutH ³ Autor ³ Materiais          ³ Data ³ 15/01/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Realiza a inclusao dos Helps de Campo - DCL-EST            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function UDCLEPutH()

PutHelp('PLB2_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLB2_TANQUE',{'Numero do Tanque'},{'Numero do Tanque'},{'Numero do Tanque'},.T.)
PutHelp('PLB2_COD',{'Codigo do Produto'},{'Codigo do Produto'},{'Codigo do Produto'},.T.)
PutHelp('PLB2_DESC',{'Nome do Produto'},{'Nome do Produto'},{'Nome do Produto'},.T.)
PutHelp('PLB2_VOLTUB',{'Volume Temp.Amb.Tubulacao'},{'Volume Temp.Amb.Tubulacao'},{'Volume Temp.Amb.Tubulacao'},.T.)
PutHelp('PLB2_CAPTOT',{'Capac.Total do Tanque'},{'Capac.Total do Tanque'},{'Capac.Total do Tanque'},.T.)
PutHelp('PLB2_ABERTU',{'Abertura'},{'Abertura'},{'Abertura'},.T.)
PutHelp('PLB2_RECEB',{'Total Recebido Dia'},{'Total Recebido Dia'},{'Total Recebido Dia'},.T.)
PutHelp('PLB2_SAIDA',{'Saida Dia'},{'Saida Dia'},{'Saida Dia'},.T.)
PutHelp('PLB2_DISPO',{'Volume Disponivel'},{'Volume Disponivel'},{'Volume Disponivel'},.T.)
PutHelp('PLB3_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLB3_DATA',{'Data da Medicao'},{'Data da Medicao'},{'Data da Medicao'},.T.)
PutHelp('PLB3_TANQUE',{'Numero do Tanque'},{'Numero do Tanque'},{'Numero do Tanque'},.T.)
PutHelp('PLB3_COD',{'Codigo do Produto'},{'Codigo do Produto'},{'Codigo do Produto'},.T.)
PutHelp('PLB3_DESC',{'Nome do Produto'},{'Nome do Produto'},{'Nome do Produto'},.T.)
PutHelp('PLB3_ALTPRO',{'Altura do Produto'},{'Altura do Produto'},{'Altura do Produto'},.T.)
PutHelp('PLB3_ALTAGU',{'Altura da Agua'},{'Altura da Agua'},{'Altura da Agua'},.T.)
PutHelp('PLB3_VOLPRO',{'Volume do Produto'},{'Volume do Produto'},{'Volume do Produto'},.T.)
PutHelp('PLB3_VOLAGU',{'Volume Agua'},{'Volume Agua'},{'Volume Agua'},.T.)
PutHelp('PLB3_TEMP1',{'Temperatura Tanque Topo'},{'Temperatura Tanque Topo'},{'Temperatura Tanque Topo'},.T.)
PutHelp('PLB3_TEMP2',{'Temperatura Tanque Meio'},{'Temperatura Tanque Meio'},{'Temperatura Tanque Meio'},.T.)
PutHelp('PLB3_TEMP3',{'Temperatura Tanque Fundo'},{'Temperatura Tanque Fundo'},{'Temperatura Tanque Fundo'},.T.)
PutHelp('PLB3_TEMP',{'Temperatura Tanque Media'},{'Temperatura Tanque Media'},{'Temperatura Tanque Media'},.T.)
PutHelp('PLB3_AMTEMP',{'Temperatura da Amostra'},{'Temperatura da Amostra'},{'Temperatura da Amostra'},.T.)
PutHelp('PLB3_AMDENS',{'Densidade da Amostra'},{'Densidade da Amostra'},{'Densidade da Amostra'},.T.)
PutHelp('PLB3_DENS20',{'Densidade a 20 Graus'},{'Densidade a 20 Graus'},{'Densidade a 20 Graus'},.T.)
PutHelp('PLB3_FATCOR',{'Fator de Correcao'},{'Fator de Correcao'},{'Fator de Correcao'},.T.)
PutHelp('PLB3_VOLAMB',{'Volume Amb'},{'Volume Amb'},{'Volume Amb'},.T.)
PutHelp('PLB3_VOL20',{'Volume a 20 Graus'},{'Volume a 20 Graus'},{'Volume a 20 Graus'},.T.)
PutHelp('PLB3_OBS',{'Observacao'},{'Observacao'},{'Observacao'},.T.)
PutHelp('PLB3_ENTRAD',{'Entrada'},{'Entrada'},{'Entrada'},.T.)
PutHelp('PLB3_SAIDA',{'Saida'},{'Saida'},{'Saida'},.T.)
PutHelp('PLB3_ETRANS',{'Entrad. Transf'},{'Entrad. Transf'},{'Entrad. Transf'},.T.)
PutHelp('PLB3_STRANS',{'Saida Transf.'},{'Saida Transf.'},{'Saida Transf.'},.T.)
PutHelp('PLB3_SOBRA',{'Total de Sobra'},{'Total de Sobra'},{'Total de Sobra'},.T.)
PutHelp('PLB4_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLB4_TANQUE',{'Tanque'},{'Tanque'},{'Tanque'},.T.)
PutHelp('PLB4_COD',{'Produto'},{'Produto'},{'Produto'},.T.)
PutHelp('PLB4_DESC',{'Descricao Produto'},{'Descricao Produto'},{'Descricao Produto'},.T.)
PutHelp('PLB4_LASTRO',{'Selo do Tanque em Litro'},{'Selo do Tanque em Litro'},{'Selo do Tanque em Litro'},.T.)
PutHelp('PLB4_CMINI',{'Centimetro Inicial'},{'Centimetro Inicial'},{'Centimetro Inicial'},.T.)
PutHelp('PLB4_CMFIM',{'Centimetro Final'},{'Centimetro Final'},{'Centimetro Final'},.T.)
PutHelp('PLB4_FATOR',{'Fator de Calculo (l/cm)'},{'Fator de Calculo (l/cm)'},{'Fator de Calculo (l/cm)'},.T.)
PutHelp('PLB4_ACUM',{'Amarracao Acumulada'},{'Amarracao Acumulada'},{'Amarracao Acumulada'},.T.)
PutHelp('PLB5_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLB5_DATA',{'Data da Diferenca'},{'Data da Diferenca'},{'Data da Diferenca'},.T.)
PutHelp('PLB5_TIPO',{'Tipo do Movimento'},{'Tipo do Movimento'},{'Tipo do Movimento'},.T.)
PutHelp('PLB5_LOCAL',{'Cessionaria'},{'Cessionaria'},{'Cessionaria'},.T.)
PutHelp('PLB5_CESSI',{'Nome da Cessionaria'},{'Nome da Cessionaria'},{'Nome da Cessionaria'},.T.)
PutHelp('PLB5_COD',{'Codigo do produto'},{'Codigo do produto'},{'Codigo do produto'},.T.)
PutHelp('PLB5_DESC',{'Descriao do Produto'},{'Descriao do Produto'},{'Descriao do Produto'},.T.)
PutHelp('PLB5_QUANT',{'Quantidade de Perdas'},{'Quantidade de Perdas'},{'Quantidade de Perdas'},.T.)
PutHelp('PLB5_VALOR',{'Valor a de perdas'},{'Valor a de perdas'},{'Valor a de perdas'},.T.)
PutHelp('PLB5_MOTIVO',{'Motivo'},{'Motivo'},{'Motivo'},.T.)
PutHelp('PLB6_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLB6_COD',{'Codigo da Cessionaria'},{'Codigo da Cessionaria'},{'Codigo da Cessionaria'},.T.)
PutHelp('PLB6_LOJA',{'Loja da Cessionaria'},{'Loja da Cessionaria'},{'Loja da Cessionaria'},.T.)
PutHelp('PLB6_NREDUZ',{'Nome reduzido da cessiona'},{'Nome reduzido da cessiona'},{'Nome reduzido da cessiona'},.T.)
PutHelp('PLB6_LOCAL',{'Local Mov.Est. Cessionari'},{'Local Mov.Est. Cessionari'},{'Local Mov.Est. Cessionari'},.T.)
PutHelp('PLB6_ALUGUE',{'Valor do Alug. das Salas'},{'Valor do Alug. das Salas'},{'Valor do Alug. das Salas'},.T.)
PutHelp('PLB6_SEGURO',{'Vl.Seguro'},{'Vl.Seguro'},{'Vl.Seguro'},.T.)
PutHelp('PLB6_VOL1',{'Primeiro volume'},{'Primeiro volume'},{'Primeiro volume'},.T.)
PutHelp('PLB6_VAL1',{'Valor a ser cobr.p/M3'},{'Valor a ser cobr.p/M3'},{'Valor a ser cobr.p/M3'},.T.)
PutHelp('PLB6_VOL2',{'Volume 2 (M3)'},{'Volume 2 (M3)'},{'Volume 2 (M3)'},.T.)
PutHelp('PLB6_VAL2',{'Valor 2 por (M3)'},{'Valor 2 por (M3)'},{'Valor 2 por (M3)'},.T.)
PutHelp('PLB6_VOL3',{'Volume 3'},{'Volume 3'},{'Volume 3'},.T.)
PutHelp('PLB6_VAL3',{'Valor 3 por (M3)'},{'Valor 3 por (M3)'},{'Valor 3 por (M3)'},.T.)
PutHelp('PLB6_MAXIMO',{'Percentual Max. Perda'},{'Percentual Max. Perda'},{'Percentual Max. Perda'},.T.)
PutHelp('PLB6_SAALUG',{'Cons.Sd.Ant.p/Aluguel'},{'Cons.Sd.Ant.p/Aluguel'},{'Cons.Sd.Ant.p/Aluguel'},.T.)
PutHelp('PLB6_SAPERD',{'Cons.Sd.Ant.p/Rateio Perd'},{'Cons.Sd.Ant.p/Rateio Perd'},{'Cons.Sd.Ant.p/Rateio Perd'},.T.)
PutHelp('PLBA_FILIAL',{'Filial do Sistema'},{'Filial do Sistema'},{'Filial do Sistema'},.T.)
PutHelp('PLBA_DATA',{'Data Coleta Temperatura'},{'Data Coleta Temperatura'},{'Data Coleta Temperatura'},.T.)
PutHelp('PLBA_COD',{'Codigo do Produto'},{'Codigo do Produto'},{'Codigo do Produto'},.T.)
PutHelp('PLBA_DESC',{'Nome do Produto'},{'Nome do Produto'},{'Nome do Produto'},.T.)
PutHelp('PLBA_TANQUE',{'Codigo do Tanque 1'},{'Codigo do Tanque 1'},{'Codigo do Tanque 1'},.T.)
PutHelp('PLBA_HORAIN',{'Hora de Inicio'},{'Hora de Inicio'},{'Hora de Inicio'},.T.)
PutHelp('PLBA_HORAFI',{'Hora Final'},{'Hora Final'},{'Hora Final'},.T.)
PutHelp('PLBA_TEMP',{'Temperatura do Tanque'},{'Temperatura do Tanque'},{'Temperatura do Tanque'},.T.)
PutHelp('PLBA_TEMPAM',{'Temperatura da Amostra'},{'Temperatura da Amostra'},{'Temperatura da Amostra'},.T.)
PutHelp('PLBA_DENSID',{'Densidade da Amostra'},{'Densidade da Amostra'},{'Densidade da Amostra'},.T.)
PutHelp('PLBA_FATOR',{'Fator de Correcao 1'},{'Fator de Correcao 1'},{'Fator de Correcao 1'},.T.)
PutHelp('PLBA_ITEM',{'Item'},{'Item'},{'Item'},.T.)
PutHelp('PA1_T_MUNSI',{'Codigo Municipio i-SIMP'},{'Codigo Municipio i-SIMP'},{'Codigo Municipio i-SIMP'},.T.)
PutHelp('PA1_T_ATVSI',{'Codigo Ativid Econ.i-SIMP'},{'Codigo Ativid Econ.i-SIMP'},{'Codigo Ativid Econ.i-SIMP'},.T.)
PutHelp('PA1_T_PAISI',{'Codigo i-SIMP do Pais'},{'Codigo i-SIMP do Pais'},{'Codigo i-SIMP do Pais'},.T.)
PutHelp('PA1_T_CODSI',{'Codigo i-SIMP do Cliente'},{'Codigo i-SIMP do Cliente'},{'Codigo i-SIMP do Cliente'},.T.)
PutHelp('PA1_T_INST',{'Codigo da Inst. SIMP'},{'Codigo da Inst. SIMP'},{'Codigo da Inst. SIMP'},.T.)
PutHelp('PA1_X_CT',{'Classificacao tributaria'},{'Classificacao tributaria'},{'Classificacao tributaria'},.T.)
PutHelp('PA1_X_CT2',{'2a.classif. tributaria cl'},{'2a.classif. tributaria cl'},{'2a.classif. tributaria cl'},.T.)
PutHelp('PA2_T_MUNSI',{'Codigo Municipio i-SIMP'},{'Codigo Municipio i-SIMP'},{'Codigo Municipio i-SIMP'},.T.)
PutHelp('PA2_T_ATVSI',{'Atividade Econ i-SIMP'},{'Atividade Econ i-SIMP'},{'Atividade Econ i-SIMP'},.T.)
PutHelp('PA2_T_PAISI',{'Codigo i-SIMP do Pais'},{'Codigo i-SIMP do Pais'},{'Codigo i-SIMP do Pais'},.T.)
PutHelp('PA2_T_CODSI',{'Codigo i-SIMP'},{'Codigo i-SIMP'},{'Codigo i-SIMP'},.T.)
PutHelp('PA2_T_INST',{'Codigo da Instalacao SIMP'},{'Codigo da Instalacao SIMP'},{'Codigo da Instalacao SIMP'},.T.)
PutHelp('PB1_CODSIMP',{'Codigo i-SIMP do Produto'},{'Codigo i-SIMP do Produto'},{'Codigo i-SIMP do Produto'},.T.)
PutHelp('PB1_X_PRCPE',{'Preco Unit.p/Perdas'},{'Preco Unit.p/Perdas'},{'Preco Unit.p/Perdas'},.T.)
PutHelp('PB1_X_ONU',{'Codigo ONU do produto'},{'Codigo ONU do produto'},{'Codigo ONU do produto'},.T.)
PutHelp('PB1_X_REQUI',{'Precisa requisitar'},{'Precisa requisitar'},{'Precisa requisitar'},.T.)
PutHelp('PB1_X_RISCO',{'Classe de Risco'},{'Classe de Risco'},{'Classe de Risco'},.T.)
PutHelp('PB1_T_PMAX',{'Percentual perda Maxima'},{'Percentual perda Maxima'},{'Percentual perda Maxima'},.T.)
PutHelp('PB1_X_CT',{'Classif. tributaria prod.'},{'Classif. tributaria prod.'},{'Classif. tributaria prod.'},.T.)
PutHelp('PB1_CODIF',{'Número de autorização do'},{'Número de autorização do'},{'Número de autorização do'},.T.)
PutHelp('PB5_SIMPANT',{'Cód. Prod. SIMP Antigo'},{'Cód. Prod. SIMP Antigo'},{'Cód. Prod. SIMP Antigo'},.T.)
PutHelp('PBV_TIPO',{'Tipo de Item'},{'Tipo de Item'},{'Tipo de Item'},.T.)
PutHelp('PD1_X_TPOP',{'Tipo OP'},{'Tipo OP'},{'Tipo OP'},.T.)
PutHelp('PD1_DUTO',{'Codigo do Duto'},{'Codigo do Duto'},{'Codigo do Duto'},.T.)
PutHelp('PD1_T_DPROV',{'Documento Provisorio'},{'Documento Provisorio'},{'Documento Provisorio'},.T.)
PutHelp('PD1_T_SERVI',{'Servico i-SIMP contratado'},{'Servico i-SIMP contratado'},{'Servico i-SIMP contratado'},.T.)
PutHelp('PD1_X_ENT',{'Data da Entrega'},{'Data da Entrega'},{'Data da Entrega'},.T.)
PutHelp('PD1_T_VGLP',{'Codigo do Vasilhame GLP'},{'Codigo do Vasilhame GLP'},{'Codigo do Vasilhame GLP'},.T.)
PutHelp('PD1_X_APUR',{'Quantidade Apurada'},{'Quantidade Apurada'},{'Quantidade Apurada'},.T.)
PutHelp('PD1_T_LI',{'Numero da Licenca de Imp.'},{'Numero da Licenca de Imp.'},{'Numero da Licenca de Imp.'},.T.)
PutHelp('PD1_T_TEMPT',{'Temperatura do Tanque'},{'Temperatura do Tanque'},{'Temperatura do Tanque'},.T.)
PutHelp('PD1_T_DI',{'Num. da Declaracao de Imp'},{'Num. da Declaracao de Imp'},{'Num. da Declaracao de Imp'},.T.)
PutHelp('PD1_T_TEMPA',{'Temperatura Amostra'},{'Temperatura Amostra'},{'Temperatura Amostra'},.T.)
PutHelp('PD1_T_EMBAR',{'Codigo da Embarcacao'},{'Codigo da Embarcacao'},{'Codigo da Embarcacao'},.T.)
PutHelp('PD1_T_DENSA',{'Densidade'},{'Densidade'},{'Densidade'},.T.)
PutHelp('PD1_X_FAT',{'Fator de Correcao'},{'Fator de Correcao'},{'Fator de Correcao'},.T.)
PutHelp('PD1_X_QTD1',{'Quantidade a 20 graus'},{'Quantidade a 20 graus'},{'Quantidade a 20 graus'},.T.)
PutHelp('PD1_X_TQ',{'Tanque'},{'Tanque'},{'Tanque'},.T.)
PutHelp('PD1_X_ATUTQ',{'Atualiza Tanque'},{'Atualiza Tanque'},{'Atualiza Tanque'},.T.)
PutHelp('PD1_X_TRANS',{'Cod. do Transportador'},{'Cod. do Transportador'},{'Cod. do Transportador'},.T.)
PutHelp('PD1_X_VIA',{'Tipo de Descarga'},{'Tipo de Descarga'},{'Tipo de Descarga'},.T.)
PutHelp('PD1_T_MODAL',{'Via Transp. Modal ANP'},{'Via Transp. Modal ANP'},{'Via Transp. Modal ANP'},.T.)
PutHelp('PD1_T_MASSA',{'Massa Especifica do Prod.'},{'Massa Especifica do Prod.'},{'Massa Especifica do Prod.'},.T.)
PutHelp('PD3_X_TQ',{'Tanque'},{'Tanque'},{'Tanque'},.T.)
PutHelp('PD3_T_TEMPA',{'Temperatura da Amostra'},{'Temperatura da Amostra'},{'Temperatura da Amostra'},.T.)
PutHelp('PD3_T_TEMPT',{'Temperatura do Tanque'},{'Temperatura do Tanque'},{'Temperatura do Tanque'},.T.)
PutHelp('PD3_T_DENSA',{'Densidade a Ambiente'},{'Densidade a Ambiente'},{'Densidade a Ambiente'},.T.)
PutHelp('PD3_T_QTAMB',{'Quantidade Ambiente'},{'Quantidade Ambiente'},{'Quantidade Ambiente'},.T.)
PutHelp('PD3_T_FATCO',{'Fator de Correcao'},{'Fator de Correcao'},{'Fator de Correcao'},.T.)
PutHelp('PD3_X_TMT',{'Tipo Mov.p/ajuste'},{'Tipo Mov.p/ajuste'},{'Tipo Mov.p/ajuste'},.T.)
PutHelp('PD3_X_CLI',{'Cod do Fornecedor'},{'Cod do Fornecedor'},{'Cod do Fornecedor'},.T.)
PutHelp('PD3_X_LOJA',{'Codigo da Loja Fornecedor'},{'Codigo da Loja Fornecedor'},{'Codigo da Loja Fornecedor'},.T.)
PutHelp('PD3_X_NF',{'Nr.Orp'},{'Nr.Orp'},{'Nr.Orp'},.T.)
PutHelp('PD3_T_MASSA',{'Massa Especifica do Prod.'},{'Massa Especifica do Prod.'},{'Massa Especifica do Prod.'},.T.)
PutHelp('PD3_OBS',{'Observacao'},{'Observacao'},{'Observacao'},.T.)
PutHelp('PF1_BOMDES',{'NFE Bombeio/Descarga'},{'NFE Bombeio/Descarga'},{'NFE Bombeio/Descarga'},.T.)
PutHelp('PF5_T_OPSIM',{'Codigo da Oper. SIMP'},{'Codigo da Oper. SIMP'},{'Codigo da Oper. SIMP'},.T.)
PutHelp('PF5_X_TMT',{'Tipo de Mov. Tanque'},{'Tipo de Mov. Tanque'},{'Tipo de Mov. Tanque'},.T.)

Return