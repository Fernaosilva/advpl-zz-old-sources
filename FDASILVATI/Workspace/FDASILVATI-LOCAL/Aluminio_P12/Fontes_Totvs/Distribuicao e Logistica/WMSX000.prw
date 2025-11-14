#INCLUDE "WMSX000.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*{Protheus.doc} WMSX000

Função que cria uma tela aonde se pode ser incluidos ou alterados os parametros que existem na base

@author
@since
@version 1.0
*/

Function WMSX000()

    FWExecView(STR0001, 'WMSX000', 3, , {|| .T. } ) //-- Parâmetros do WMS

Return NIL

//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel   := Nil
Local oStruct  := FWFormModelStruct():New()
Local cConteud := {}
Local nCont    := 0
Local lWmsNew  := SuperGetMV('MV_WMSNEW',.F.,.F.)

    DbSelectArea("SX6")
    SX6->( dbSetOrder(1) )
    If SX6->( dbSeek(cFilAnt+"MV_INTDL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_INTDL") ))
    	oStruct:AddField(STR0002, ; //-- Integração Logística
				AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
               	AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_INTDL',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_INTWMS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_INTWMS") ))
        oStruct:AddField(STR0154, ; //-- Integração WMS
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_INTWMS',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSATDT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSATDT") ))
    	oStruct:AddField(STR0005, ; //-- Data do Protheus diferente da data do sistema
				AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
               	AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
               	1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSATDT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMABP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMABP") ))
		oStruct:AddField(STR0006, ; //-- Reabastecimento até completar o picking
				AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSMABP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMULP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMULP") ))
    	oStruct:AddField(STR0007, ; //-- Considera Multiplas Endereços de Picking
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSMULP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSREFS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSREFS") ))
    	oStruct:AddField(STR0009, ; //-- Refresh do monitor de serviços (em segundos)
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                12,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSREFS',.F.,'10')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSVLDE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLDE") ))
        oStruct:AddField(STR0014, ; //-- Habilita vallidações no estorno do serviço WMS na rotina Exec. de serviços
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSVLDE',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSVLDT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLDT") )))
        oStruct:AddField(STR0015, ; //-- Habilita validação do movimento do WMS na rotina de transferência
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSVLDT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSNVOL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSNVOL") ))
        oStruct:AddField(STR0018, ; //-- Número sequencial das etiquetas de volume
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                10,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSNVOL',.F.,'')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSCEXP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSCEXP") ))
        oStruct:AddField(STR0019, ; //-- Usa nova rotina de conferência dos produtos na expedição
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), "C", ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0020,STR0021,STR0022,STR0129},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSCEXP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Sim e bloqueia faturamento"###"2=Sim, e não bloqueia faturamento"###"3=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSWCP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSWCP") ))
        oStruct:AddField(STR0023, ; //-- Campos da tabela SB5 que devem ser considerados pelo Wizard de Complemento Produtos
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                250,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSWCP',.F.,'')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf

	If SX6->( dbSeek(cFilAnt+"MV_WMSRDST") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRDST") ))
        oStruct:AddField(STR0024, ; //-- Execução de serviços RDMAKE via rádio frequência, deve alterar o status do serviço
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSRDST',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_REINAUT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_REINAUT") ))
        oStruct:AddField(STR0026, ; //-- Reinicio automatico das tarefas interrompidas
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_REINAUT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSMTEA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMTEA") )))
        oStruct:AddField(STR0028, ; //-- Permite selecionar multiplas tarefas
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), "C", ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0029, STR0030, STR0031, STR0032},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSMTEA',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 0=Nenhum"###"1=Apanhe"###"2=Endereçar"###"3=Ambos"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMDES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMDES") ))
        oStruct:AddField(STR0033, ; //-- Método de descarga quando utiliza multiplas tarefas
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), "C", ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0034,STR0035},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSMDES',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 0=End.Destino+Produto+Lote+SubLote"###"1=Inverso da Carga,com produtos,lotes com mesmo endereço de destino"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_ENDFIRF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ENDFIRF") ))
        oStruct:AddField(STR0036, ; //-- Nível Final do Endereço a ser mostrado nas rotinas de RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                2,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_ENDFIRF',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_ENDINRF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ENDINRF") ))
        oStruct:AddField(STR0037, ; //-- Nível Inicial do Endereço a ser mostrado nas rotinas de RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                2,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_ENDINRF',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_MAXCONT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_MAXCONT") ))
        oStruct:AddField(STR0038, ; //-- Número de contagens que o conferente pode executar
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_MAXCONT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RADIOF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RADIOF") ))
        oStruct:AddField(STR0041, ; //-- Utiliza Rádio Frequência
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_RADIOF',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFIDLES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFIDLES") ))
        oStruct:AddField(STR0042, ; //-- Tempo em mili-segundos em que o sistema ficará em pausa hibernando
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                12,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_RFIDLES',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFIDLEW") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFIDLEW") ))
        oStruct:AddField(STR0043, ; //-- Tempo em mili-segundos em que o sistema ficará em pausa acordado
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                12,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_RFIDLEW',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFINFAZ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFINFAZ") ))
        oStruct:AddField(STR0044, ; //-- Informa localização a cada opção de Convocação RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0039, STR0040},.F./*lOBRIG*/,{||SuperGetMV('MV_RFINFAZ',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFSLEEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFSLEEP") ))
        oStruct:AddField(STR0045, ; //-- Ativa Tratamento de Hibernação
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                12,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_RFSLEEP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSLOTE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLOTE") ))
        oStruct:AddField(STR0046, ; //-- Solicita confirmação de lotes nas operações com RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSLOTE',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSUMI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSUMI") )))
    	oStruct:AddField(STR0047, ; //-- Unidade de medida utilizada
    			AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
    			AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
    			1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0048, STR0049, STR0050, STR0051},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSUMI',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=1a.UM"###"2=2a.UM"###"3=Unitizador"###"4=UMI"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSDOC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSDOC") ))
        oStruct:AddField(STR0052, ; //-- Diretório dos documentos/logs
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSDOC',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf

    If SX6->( dbSeek(cFilAnt+"MV_WMSVSTC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVSTC") ))
        oStruct:AddField(STR0059, ; //-- Apresenta a descrição detalhada do produto nas telas de coletor RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSVSTC',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSAPAN") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSAPAN") ))
        oStruct:AddField(STR0137, ; //-- Apresenta a descrição detalhada do endereço nas telas de coletor RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSAPAN',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Sim"###"2=Não"
    EndIf

    If SX6->( dbSeek(cFilAnt+"MV_WMSQSEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSQSEP") ))
        oStruct:AddField(STR0060, ; //-- Quantidade de tolerância para separação a maior
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                12,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSQSEP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSFSEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSFSEP") ))
        oStruct:AddField(STR0061, ; //-- Finaliza separação/reabastecimento
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                30,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSFSEP',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSALOT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSALOT") ))
        oStruct:AddField(STR0062, ; //-- Permite alterar nro lote na separação RF
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0063,STR0064,STR0065},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSALOT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Não"###"2=Sim"###"3=Confirmação"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSSQPR") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSQPR") ))
        oStruct:AddField(STR0066, ; //-- Sequencial para determinar a sequencia de execução dos serviços
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSSQPR',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSPRIO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSPRIO") ))
        oStruct:AddField(STR0067, ; //-- Regra para compor a prioridade de convocação
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSPRIO',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSCOMP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSCOMP") ))
        oStruct:AddField(STR0068, ; //-- Determina a ordem de separação somente após a conclusão da carga/documento
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSCOMP',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_TPCONVO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_TPCONVO") ))
        oStruct:AddField(STR0069, ; //-- Tipo de convocação para rádio frequência
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), "C", ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0070, STR0071, STR0072},.F./*lOBRIG*/,{||SuperGetMV('MV_TPCONVO',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) // 1=Atividade // 2=Tarefa/Produto // 3=Tarefa/Completa
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_CQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CQ") ))
        oStruct:AddField(STR0073, ; //-- Local (Almoxarifado) Controle de Qualidade
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                6,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_CQ',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DISTAUT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DISTAUT") ))
        oStruct:AddField(STR0074, ; //-- Amarração entre almoxarifado e localização
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_DISTAUT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DOCTRAN") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DOCTRAN") ))
        oStruct:AddField(STR0075, ; //-- Numero documento transferência automática
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_DOCTRAN',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOGMOV") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOGMOV") ))
        oStruct:AddField(STR0076, ; //-- Ativa a verificação de movimentações para Produtos com Rastro e/ou Localização
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003,STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_LOGMOV',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSAGLU") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSAGLU") ))
        oStruct:AddField(STR0077, ; //-- Aglutina itens do mesmo lote e sub-lote
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSAGLU',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSRELI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRELI") )))
    	oStruct:AddField(STR0078, ; //-- Realiza a reliberação do pedido para o último endereço
    			AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
    			AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
    			1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0063, STR0064},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSRELI',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Não"###"2=Sim"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_ESTNEG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ESTNEG") ))
        oStruct:AddField(STR0079, ; //-- Permite saldo negativo
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003,STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_ESTNEG',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_NTOL1UM") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_NTOL1UM") ))
        oStruct:AddField(STR0080, ; //-- Tolerância para cálculos com a 1 UM
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                5,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_NTOL1UM',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_ULMES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ULMES") ))
        oStruct:AddField(STR0081, ; //-- Data último fechamento do estoque
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_ULMES',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_FORMLOT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_FORMLOT") ))
        oStruct:AddField(STR0082, ; //-- Codigo da formula default utilizada para preenchimento dos lotes
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_FORMLOT',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOTEUNI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOTEUNI") ))
        oStruct:AddField(STR0083, ; //-- Utiliza conceito de lote único
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,0/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_LOTEUNI',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOTVENC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOTVENC") ))
        oStruct:AddField(STR0084, ; //-- Utiliza Lotes/Sub-Lotes com a data de validade vencida
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_LOTVENC',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RASTRO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RASTRO") ))
        oStruct:AddField(STR0085, ; //-- Utiliza Rastreabilidade dos Lotes de Producao
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_RASTRO',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_CAPLOCA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CAPLOCA") ))
        oStruct:AddField(STR0088, ; //-- Avalia capacidade dos endereços
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_CAPLOCA',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DESCEND") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DESCEND") ))
        oStruct:AddField(STR0089, ; //-- Descrição do endereço para endereços gerados
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_DESCEND',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_GERABLQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_GERABLQ") ))
        oStruct:AddField(STR0090, ; //-- Gera bloqueio de estoque para produtos que controlam rastro ou localização
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003,STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_GERABLQ',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOCALIZ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOCALIZ") ))
        oStruct:AddField(STR0091, ; //-- Produtos podem usar controle de localização física
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_LOCALIZ',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_MT300NG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_MT300NG") ))
        oStruct:AddField(STR0079, ; //-- Permite saldo negativo
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_MT300NG',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_PDEVLOC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_PDEVLOC") ))
        oStruct:AddField(STR0092, ; //-- Ao ocorrer um estorno de movimento com controle de localização deve-se
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), "C", ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0093,STR0094,STR0095},.F./*lOBRIG*/,{||SuperGetMV('MV_PDEVLOC',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 0=Redistribuir"###"1=Localização Original"###"2=Perguntar"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSACAR") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSACAR") ))
        oStruct:AddField(STR0096, ; //-- Permite aglutinar produto + carga
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0003, STR0004},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSACAR',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //-- 1=Processos por carga"###"2=Processos por documento/serie"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_CGTRANS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CGTRANS") ))
        oStruct:AddField(STR0099, ; //-- Utiliza Carga
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                50,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_CGTRANS',.F.,'S')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
    EndIf
	If lWmsNew
	    If SX6->( dbSeek(cFilAnt+"MV_WMSDPCA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSDPCA") ))
	        oStruct:AddField(STR0135, ; //-- Efetua Automaticamente a Distribuição Produto com Pedido Compra
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0160,STR0161,STR0162,STR0163,STR0164},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSDPCA',.F.,'0')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) // 0=Não Utiliza | 1=Rateio Direto | 2=Rateio Proporcional | 3=Rateio Unidade + Proporcional | 4=Rateio Direto Pedido de Venda + Proporcional Plano de Distribuição
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSBLQE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSBLQE") ))
	        oStruct:AddField(STR0136, ; //-- Bloqueia saldo ate encerramento do endereçamento
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSBLQE',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSLCFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLCFT") ))
	        oStruct:AddField(STR0138, ; //-- Armazem de falta da conferência recebimento
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                2,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSLCFT',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSENFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSENFT") ))
	        oStruct:AddField(STR0140, ; //-- Endereço de falta da conferência de recebimento
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                15,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSENFT',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSLCEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLCEX") ))
	        oStruct:AddField(STR0139, ; //-- Armazem de excesso da conferência de recebimento
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                2,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSLCEX',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSENEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSENEX") ))
	        oStruct:AddField(STR0159, ; //-- Endereço de excesso da conferência de recebimento
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                15,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSENEX',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMEX") ))
	        oStruct:AddField(STR0141, ; //-- Tipo de movimentação de entrada no armazém de excesso
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSTMEX',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSSREX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSREX") ))
	        oStruct:AddField(STR0142, ; //-- Serviço para movimentos de entrada no armazém de excesso
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSSREX',.F.,' ')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSVLAG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLAG") ))
	        oStruct:AddField(STR0143, ; //-- Monta volume de movimentos aglutinados na montagem durante a separação
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSVLAG',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSROA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSROA") ))
	        oStruct:AddField(STR0146, ; //-- Utiliza sequencia automática no romaneio de embarque
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSROA',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSROM") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSROM") ))
	        oStruct:AddField(STR0144, ; //-- Sequencial romaneio de embarque
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                8,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSROM',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSRRCL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRRCL") ))
	        oStruct:AddField(STR0145, ; //-- Restringir romaneio de embarque por cliente e loja
	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
	                1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0165,STR0166,STR0167,STR0168},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSRRCL',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSFUNC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSFUNC") ))
	    	oStruct:AddField(STR0147, ; //-- Solicitar função do Recurso na Convocação
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSFUNC',.F.,.F.)}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
        If SX6->( dbSeek(cFilAnt+"MV_WMSTMRE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMRE") ))
	    	oStruct:AddField(STR0155, ; //-- "Tipo de movimentação de retirada do armazém atual"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSTMRE',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
        If SX6->( dbSeek(cFilAnt+"MV_WMSSRRE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSRRE") ))
	    	oStruct:AddField(STR0156, ; //-- "Serviço para movimento de retirada do armazém atual"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSSRRE',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
		 If SX6->( dbSeek(cFilAnt+"MV_WMSTMFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMFT") ))
	    	oStruct:AddField(STR0157, ; //-- "Tipo de movimentação de entrada no armazém de falta"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSTMFT',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
		 If SX6->( dbSeek(cFilAnt+"MV_WMSSRFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSRFT") ))
	    	oStruct:AddField(STR0158, ; //-- "Serviço para movimento de entrada no armazém de falta"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSSRFT',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
        If SX6->( dbSeek(cFilAnt+"MV_WMSTMMT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMMT") ))
	    	oStruct:AddField(STR0169, ; //-- "Tipo de movimentação produção para montagem WMS"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSTMMT',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
        If SX6->( dbSeek(cFilAnt+"MV_WMSTMRQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMRQ") ))
	    	oStruct:AddField(STR0171, ; //-- "Tipo de movimentação de requisição para produção na montagem WMS"
                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
                3,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,,.F./*lOBRIG*/,{||SuperGetMV('MV_WMSTMRQ',.F.,"")}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
        EndIf
	EndIf
	If SX6->( dbSeek(cFilAnt+"MV_WMSACEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSACEX") ))
		oStruct:AddField(STR0148, ; //-- "Aglutinação da carga"
	       AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
			AllTrim(SX6->X6_VAR), AllTrim(SX6->X6_TIPO), ;
			1,/*nDECIMAL*/,/*bVALID*/,/*bWHEN*/,{STR0149,STR0150,STR0151},.F./*lOBRIG*/,{||SuperGetMV('MV_WMSACEX',.F.,'0')}/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/) //"0=Não Aglutina","1=Aglutina por Carga","2=Aglutina por Carga/Cliente"
	EndIf
	oModel := MPFormModel():New("WMSX000", /*bPre*/, /*bPost*/, {|oModel|WMSX000COM(oModel)} /*bCommit*/, /*bCancel*/)
	oModel:AddFields("WMSX000_01", Nil, oStruct, /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetDescription(STR0107) //-- Parâmetros
	oModel:GetModel("WMSX000_01"):SetDescription(STR0108) //-- Parâmetros WMS
	oModel:SetPrimaryKey({"MV_INTDL"})

Return oModel

//------------------------------------------------------------------------------------------------

Static Function ViewDef()
Local oView   := Nil
Local oStruct := FWFormViewStruct():New()
Local oModel  := FWLoadModel("WMSX000")
Local lWmsNew := SuperGetMV('MV_WMSNEW',.F.,.F.)

    oStruct:AddFolder("WMSGer", STR0109) //-- WMS Geral
    oStruct:AddFolder("RadFre", STR0110) //-- RF (Rádio Frequência)
    oStruct:AddFolder("CntEnd", STR0111) //-- Controle de Endereço
    oStruct:AddFolder("CntLot", STR0113) //-- Controle de Lote
    oStruct:AddFolder("Estoqu", STR0114) //-- Estoque
    oStruct:AddFolder("Recebi", STR0170) //-- Recebimento
    oStruct:AddFolder("Fatura", STR0115) //-- Faturamento
    oStruct:AddFolder("Carga",  STR0116) //-- Carga
    oStruct:AddFolder("Qualid", STR0117) //-- Qualidade
    oStruct:AddFolder("Log",    STR0118) //-- Log

    oStruct:AddGroup("GrpAtv" , STR0153, "RadFre", 2) // "Atividades"

    DbSelectArea("SX6")
    SX6->( dbSetOrder(1) )
    If SX6->( dbSeek(cFilAnt+"MV_INTDL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_INTDL") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "01", STR0119, ; //-- Integração Logística
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_INTWMS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_INTWMS") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "02", STR0154, ; //-- Integração WMS
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSATDT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSATDT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "03", STR0005, ; //-- Data do Protheus diferente da data do sistema
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMABP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMABP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "04", STR0006, ; //-- Reabastecimento até completar o picking
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMULP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMULP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "05", STR0007, ; //-- Considera Multiplas Endereços de Picking
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSREFS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSREFS") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "06", STR0009, ; //-- Refresh do monitor de serviços (em segundos)
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, "@E 999999999999",/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSVLDE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLDE") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "09", STR0014, ; //-- Habilita validações no estorno do serviço WMS na rotina Exec. de serviços
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSVLDT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLDT") )))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "10", STR0015, ; //-- Habilita validação do movimento do WMS na rotina de transferência
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSNVOL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSNVOL") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "13", STR0018, ; //-- Número sequencial das etiquetas de volume
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSCEXP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSCEXP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "14", STR0019, ; //-- Usa nova rotina de conferência dos produtos na expedição
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , "C", ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0020,STR0021,STR0022,STR0129},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim e bloqueia faturamento"###"2=Sim, e não bloqueia faturamento"###"3=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSWCP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSWCP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "15", STR0023, ; //-- Campos da tabela SB5 que devem ser considerados pelo Wizard de Complemento Produtos
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf

    /* RF */
    If SX6->( dbSeek(cFilAnt+"MV_WMSRDST") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRDST") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "16", STR0024, ; //-- Execução de serviços RDMAKE via rádio frequência, deve alterar o status do serviço
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_REINAUT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_REINAUT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "18", STR0026, ; //-- Reinicio automatico das tarefas interrompidas
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSMTEA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMTEA") )))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "19", STR0028, ; //-- Permite selecionar multiplas tarefas
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , "C", ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0029, STR0030, STR0031, STR0032},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 0=Nenhum"###"1=Apanhe"###"2=Endereçar"###"3=Ambos"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSMDES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSMDES") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "20", STR0033, ; //-- Método de descarga quando utiliza multiplas tarefas
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , "C", ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0034,STR0121},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 0=End.Destino+Produto+Lote+SubLote"###"1=Inverso da Carga"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_ENDINRF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ENDINRF") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "21", STR0037, ; //-- Nível Inicial do Endereço a ser mostrado nas rotinas de RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	EndIf
	If SX6->( dbSeek(cFilAnt+"MV_ENDFIRF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ENDFIRF") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "22", STR0036, ; //-- Nível Final do Endereço a ser mostrado nas rotinas de RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_MAXCONT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_MAXCONT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "23", STR0038, ; //-- Número de contagens que o conferente pode executar
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RADIOF") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RADIOF") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "24", STR0041, ; //-- Utiliza Rádio Frequência
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFIDLES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFIDLES") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "25", STR0042, ; //-- Tempo em mili-segundos em que o sistema ficará em pausa hibernando
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, "@E 999999999999",/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFIDLEW") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFIDLEW") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "26", STR0043, ; //-- Tempo em mili-segundos em que o sistema ficará em pausa acordado
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, "@E 999999999999",/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFINFAZ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFINFAZ") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "27", STR0044, ; //-- Informa localização a cada opção de Convocação RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0039, STR0040},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RFSLEEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RFSLEEP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "28", STR0045, ; //-- Ativa Tratamento de Hibernação
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, "@E 999999999999",/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSLOTE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLOTE") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "39", STR0046, ; //-- Solicita confirmação de lotes nas operações com RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSUMI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSUMI") )))
    	oStruct:AddField(AllTrim(SX6->X6_VAR), "29", STR0047, ; //-- Unidade de medida utilizada
           	                AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
              	             , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0048, STR0049, STR0050, STR0051},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=1a.UM"###"2=2a.UM"###"3=Unitizador"###"4=UMI"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSDOC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSDOC") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "31", STR0052, ; //-- Diretório dos documentos/logs
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSVSTC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVSTC") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "38", STR0059, ; //-- Apresenta a descrição detalhada do produto nas telas de coletor RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSAPAN") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSAPAN") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "39", STR0137, ; //-- Apresenta a descrição detalhada do endereço nas telas de coletor RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSQSEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSQSEP") ))
    	oStruct:AddField(AllTrim(SX6->X6_VAR), "30", STR0060, ; //-- Quantidade de tolerância para separação a maior
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, "@E 999999999999",/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSFSEP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSFSEP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "40", STR0061, ; //-- Finaliza separação/reabastecimento
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSALOT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSALOT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "41", STR0062, ; //-- Permite alterar nro lote na separação RF
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0063,STR0064,STR0065},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Não"###"2=Sim"###"3=Confirmação"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSSQPR") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSQPR") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "42", STR0066, ; //-- Sequencial para determinar a sequencia de execução dos serviços
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSPRIO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSPRIO") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "43", STR0067, ; //-- Regra para compor a prioridade de convocação
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSCOMP") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSCOMP") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "44", STR0068, ; //-- Determina a ordem de separação somente após a conclusão da carga/documento
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_TPCONVO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_TPCONVO") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "45", STR0069, ; //-- Tipo de convocação para rádio frequência
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , "C", ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,{STR0070, STR0071, STR0072},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Atividade"###"2=Tarefa"###"3=Serviço"
    EndIf
    /* Qualidade */
    If SX6->( dbSeek(cFilAnt+"MV_CQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CQ") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "46", STR0073, ; //-- Local (Almoxarifado) Controle de Qualidade
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Qualid"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DISTAUT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DISTAUT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "47", STR0074, ; //-- Amarração entre almoxarifado e localização
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Qualid"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DOCTRAN") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DOCTRAN") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "48", STR0075, ; //-- Numero documento transferência automática
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Qualid"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOGMOV") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOGMOV") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "49", STR0076, ; //-- Ativa a verificação de movimentações para Produtos com Rastro e/ou Localização
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Log"/*cFOLDER*/,/*cGRUP*/,{STR0003,STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSAGLU") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSAGLU") ))
    	oStruct:AddField(AllTrim(SX6->X6_VAR), "50", STR0077, ; //-- Aglutina item da Nota Fiscal de Saída do mesmo Lote e Sub-Lote
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Fatura"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
  	EndIf
  	If !lWmsNew .And. (SX6->( dbSeek(cFilAnt+"MV_WMSRELI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRELI") )))
  		oStruct:AddField(AllTrim(SX6->X6_VAR), "51", STR0078, ; //-- Realiza a reliberação do pedido para o último endereço
	                       AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                       , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Fatura"/*cFOLDER*/,/*cGRUP*/,{STR0063, STR0064},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Não"###"2=Sim"
	EndIf
  	If SX6->( dbSeek(cFilAnt+"MV_ESTNEG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ESTNEG") ))
		oStruct:AddField(AllTrim(SX6->X6_VAR), "52", STR0079, ; //-- Permite saldo negativo
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Estoqu"/*cFOLDER*/,/*cGRUP*/,{STR0003,STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	EndIf
	If SX6->( dbSeek(cFilAnt+"MV_NTOL1UM") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_NTOL1UM") ))
    	oStruct:AddField(AllTrim(SX6->X6_VAR), "53", STR0080, ; //-- Tolerância para cálculos com a 1 UM
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Estoqu"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	EndIf
	If SX6->( dbSeek(cFilAnt+"MV_ULMES") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_ULMES") ))
      	oStruct:AddField(AllTrim(SX6->X6_VAR), "54", STR0081, ; //-- Data último fechamento do estoque
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Estoqu"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
  	EndIf

	/* CntLot */
	If SX6->( dbSeek(cFilAnt+"MV_FORMLOT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_FORMLOT") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "56", STR0082, ; //-- Codigo da formula default utilizada para preenchimento dos lotes
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntLot"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOTEUNI") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOTEUNI") ))
    	oStruct:AddField(AllTrim(SX6->X6_VAR), "55", STR0083, ; //-- Utiliza conceito de lote único
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntLot"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOTVENC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOTVENC") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "58", STR0084, ; //-- Utiliza Lotes/Sub-Lotes com a data de validade vencida
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntLot"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_RASTRO") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_RASTRO") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "59", STR0085, ; //-- Utiliza Rastreabilidade dos Lotes de Producao
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntLot"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf

	/* CntEnd */
	If SX6->( dbSeek(cFilAnt+"MV_CAPLOCA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CAPLOCA") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "60", STR0088, ; //-- Avalia capacidade dos endereços
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_DESCEND") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_DESCEND") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "61", STR0089, ; //-- Descrição do endereço para endereços gerados
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_GERABLQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_GERABLQ") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "62", STR0090, ; //-- Gera bloqueio de estoque para produtos que controlam rastro ou localização
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,{STR0003,STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_LOCALIZ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_LOCALIZ") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "63", STR0091, ; //-- Produtos podem usar controle de localização física
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- S=Sim"###"N=Não"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_MT300NG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_MT300NG") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "64", STR0079, ; //-- Permite saldo negativo
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_PDEVLOC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_PDEVLOC") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "65", STR0092, ; //-- Ao ocorrer um estorno de movimento com controle de localização deve-se
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , "C", ,/*bPICTVAR*/,,/*lCANCHANGE*/,"CntEnd"/*cFOLDER*/,/*cGRUP*/,{STR0093,STR0094,STR0095},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 0=Redistribuir"###"1=Localização Original"###"2=Perguntar"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_WMSACAR") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSACAR") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "66", STR0096, ; //-- Permite aglutinar produto + carga
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Carga"/*cFOLDER*/,/*cGRUP*/,{STR0003, STR0004},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Processos por carga"###"2=Processos por documento/serie"
    EndIf
    If SX6->( dbSeek(cFilAnt+"MV_CGTRANS") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_CGTRANS") ))
        oStruct:AddField(AllTrim(SX6->X6_VAR), "67", STR0099, ; //-- Utiliza Carga
                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Carga"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
    EndIf

    If lWmsNew
	    If SX6->( dbSeek(cFilAnt+"MV_WMSDPCA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSDPCA") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "10", STR0135, ; //-- Efetua Automaticamente a Distribuição Produto com Pedido Compra
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0160,STR0161,STR0162,STR0163,STR0164},/*nMAXLENCOMBO*/,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) // 0=Não Utiliza | 1=Rateio Direto | 2=Rateio Proporcional | 3=Rateio Unidade + Proporcional | 4=Rateio Direto Pedido de Venda + Proporcional Plano de Distribuição
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSBLQE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSBLQE") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "11", STR0136, ; //-- Bloqueia saldo até encerramento do endereçamento
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSLCFT ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLCFT ") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "12", STR0138, ; //-- Armazem de falta da conferência de recebimento
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"NNR",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSENFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSENFT") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "13", STR0140, ; //-- Endereço de falta da conferência de recebimento
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SBE",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSLCEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSLCEX") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "14", STR0139, ; //-- Armazem de excesso da conferência de recebimento
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"NNR",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSENEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSENEX") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "15", STR0159, ; //-- Endereço de excesso da conferência de recebimento
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SBE",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMEX") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "16", STR0141, ; //-- Tipo de movimentação de entrada no armazém de excesso
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SF5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSSREX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSREX") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "17", STR0142, ; //-- Serviço para movimentos de entrada no armazém de excesso
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"DC5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSVLAG") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSVLAG") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "18", STR0143, ; //-- Monta volume de movimentos aglutinados na montagem durante a separação
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSROA") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSROA") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "19", STR0146, ; //-- Utiliza sequencia automática no romaneio de embarque
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSROM") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSROM") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "20", STR0144, ; //-- Sequencial romaneio de embarque
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSRRCL") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSRRCL") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "21", STR0145, ; //-- Restringir Romaneio por Cliente e Loja
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"WMSGer"/*cFOLDER*/,/*cGRUP*/,{STR0165,STR0166,STR0167,STR0168},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSFUNC") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSFUNC") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "39", STR0147, ; //-- Solicitar função do Recurso na Convocação
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"RadFre"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //-- 1=Sim"###"2=Não"
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMRE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMRE") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "40", STR0155, ; //-- "Tipo de movimentação de retirada do armazém atual"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SF5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSSRRE") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSRRE") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "41", STR0156, ; //-- "Serviço para movimento de retirada do armazém atual"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"DC5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMFT") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "42", STR0157, ; //-- "Tipo de movimentação de entrada no armazém de falta"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SF5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSSRFT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSSRFT") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "43", STR0158, ; //-- "Serviço para movimento de entrada no armazém de falta"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"DC5",/*lCANCHANGE*/,"Recebi"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMMT") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMMT") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "69", STR0169, ; //-- "Tipo de movimentação produção para montagem WMS"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SF5",/*lCANCHANGE*/,"Estoqu"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	    If SX6->( dbSeek(cFilAnt+"MV_WMSTMRQ") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSTMRQ") ))
	        oStruct:AddField(AllTrim(SX6->X6_VAR), "70", STR0171, ; //-- "Tipo de movimentação de requisição para produção na montagem WMS"
	                           AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
	                           , SX6->X6_TIPO, ,/*bPICTVAR*/,"SF5",/*lCANCHANGE*/,"Estoqu"/*cFOLDER*/,/*cGRUP*/,,/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	    EndIf
	EndIf
	If SX6->( dbSeek(cFilAnt+"MV_WMSACEX") ) .Or. (SX6->( dbSeek(Space(FwSizeFilial())+"MV_WMSACEX") ))
		oStruct:AddField(AllTrim(SX6->X6_VAR), "68", STR0152, ; //-- "Aglutinação"
							AllTrim(AllTrim(SX6->X6_VAR)+" | "+AllTrim(X6DESCRIC())+" "+AllTrim(X6Desc1())+" "+AllTrim(X6Desc2())), ;
							, SX6->X6_TIPO, ,/*bPICTVAR*/,,/*lCANCHANGE*/,"Carga"/*cFOLDER*/,/*cGRUP*/,{STR0149,STR0150,STR0151},/*nMAXLENCOMBO*/,,/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //"0=Não Aglutina","1=Aglutina por Carga","2=Aglutina por Carga/Cliente"
	EndIf
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "WMSX000_01" , oStruct, /*cLinkID*/ )
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:SetOwnerView("WMSX000_01","MASTER")
Return oView


//------------------------------------------------------------------------------------------------

Static Function WMSX000COM(oModel)
    Local oModelPF  := oModel:GetModel('WMSX000_01')
    Local nCont
    Local aCamposPF := oModelPF:GetStruct():GetFields()

    For nCont := 1 To Len(aCamposPF)
        PUTMV(aCamposPF[nCont][3] , oModel:GetValue("WMSX000_01",aCamposPF[nCont][3]))
    Next nCont

Return .T.