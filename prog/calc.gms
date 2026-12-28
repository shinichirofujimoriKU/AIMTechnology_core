Variables
    VE(R,I,K)               'total energy demand'
    VQ(R,I,M)               'emissions'
    VTC                     'total energy system cost'
;
Positive Variables
    VS(R,I,L)               'stock capacity'
    VX(R,I,L)               'activity'
    VR(R,I,L)               'new installed capacity'
    VD(R,I,J)               'service supply'
    VC(R,I,L,L1,H)          'retrofit from L to L1'
    VP(R,I,L)               'device replacement'
    VSC(R,I,L,H)            'stock quantity after retrofit'
    RES_OCC(R,I,L)          'slack variable for operating stock balance'
    RES_END(MR,INT)         'slack variable for input output balance'
    RES_SERV(R,I,J)         'slack variable service demand'
    DVPG(R,I,L,J,dummy2)    'dummy variable for hourly power generation change'
$if %gen_band%==on VG(R,EG)         'generation by group'
$if %gen_band%==on VGS(R,EG)        'generation receiving a negative cost adjustment'
$if %gen_band%==on RES_EGX(R,EG)    'slack variable for generation above the band'
$if %gen_band%==on RES_EGN(R,EG)    'slack variable for generation below the band'
$if %cap_band%==on RES_CPX(R,EG)    'slack variable for wind and solar capacity above the band'
$if %cap_band%==on RES_CPN(R,EG)    'slack variable for wind and solar capacity below the band'
$if %cap_band%==on VRS(R,EG)        'new wind and solar capacity receiving a negative cost adjustment'
$if %prd_band%==on RES_PGX(R,PG)    'slack variable for fuel production above the band'
$if %prd_band%==on RES_PGN(R,PG)    'slack variable for fuel production below the band'
$if %prd_band%==on VPGS(R,PG)       'fuel production receiving a negative cost adjustment'
$if %fsh_band%==on RES_FGX(R,FG)    'slack variable for energy input of the fuel group above the share band'
$if %fsh_band%==on RES_FGN(R,FG)    'slack variable for energy input of the fuel group below the share band'
$if %fsh_band%==on VFGS(R,FG)       'energy input of the fuel group receiving a negative cost adjustment'
$if %bld_band%==on VB(R,BG)         'service output by share group'
$if %bld_band%==on VBS(R,BG)        'service output receiving a negative cost adjustment'
$if %bld_band%==on RES_BGX(R,BG)    'slack variable for output above the share band'
$if %bld_band%==on RES_BGN(R,BG)    'slack variable for output below the share band'
;
Equations
$if %gen_band%==on EQ_EG(R,EG)      'generation by group'
$if %gen_band%==on EQ_EGS(R,EG)     'generation receiving a negative cost adjustment'
$if %gen_band%==on EQ_EGMX(R,EG)    'Max generation constraints'
$if %gen_band%==on EQ_EGMN(R,EG)    'Min generation constraints'
$if %cap_band%==on EQ_CPMX(R,EG)    'Max wind and solar capacity constraints'
$if %cap_band%==on EQ_CPMN(R,EG)    'Min wind and solar capacity constraints'
$if %cap_band%==on EQ_CPS(R,EG)     'new capacity receiving a negative cost adjustment'
$if %prd_band%==on EQ_PGMX(R,PG)    'Max fuel production constraints'
$if %prd_band%==on EQ_PGMN(R,PG)    'Min fuel production constraints'
$if %prd_band%==on EQ_PGS(R,PG)     'fuel production receiving a negative cost adjustment'
$if %fsh_band%==on EQ_FGMX(R,FG)    'Max share constraints of the fuel groups'
$if %fsh_band%==on EQ_FGMN(R,FG)    'Min share constraints of the fuel groups'
$if %fsh_band%==on EQ_FGS(R,FG)     'energy input receiving a negative cost adjustment'
$if %bld_band%==on EQ_BG(R,BG)      'service output by share group'
$if %bld_band%==on EQ_BGS(R,BG)     'service output receiving a negative cost adjustment'
$if %bld_band%==on EQ_BGMX(R,BG)    'Max share constraints of the share groups'
$if %bld_band%==on EQ_BGMN(R,BG)    'Min share constraints of the share groups'
    EQ_SVC(R,I,J)           'service demand calculation'
    EQ_SDC(R,I,J)           'service demand balances'
    EQ_ENG(R,I,K)           'energy balances'
    EQ_ESCMX(ME,MK)         'max energy supply constraint'
    EQ_ESCMN(ME,MK)         'min energy supply constraint'
    EQ_SRCMX(R,I,L,J)       'max service share ratio constraint'
    EQ_SRCMN(R,I,L,J)       'min service share ratio constraint'
    EQ_STGMX(R,I,L,O)       'max service share constraint on technology in service sub-group'
    EQ_STGMN(R,I,L,O)       'min service share constraint on technology in service sub-group'
    EQ_RTCMX(R,I,ML)        'Max installed quantity constraints'
    EQ_RTCMN(R,I,ML)        'Min installed quantity constraints'
    EQ_STCMX(R,I,L)         'Max stock quantity constraints'
    EQ_STCMN(R,I,L)         'Min stock quantity constraints'
    EQ_SGCMX(R,I,N,J)       'Max sub-service group share constraints'
    EQ_SGCMN(R,I,N,J)       'Min sub-service group share constraints'
    EQ_SWCMX(R,I,J)         'Max regional service share constraints'
    EQ_SWCMN(R,I,J)         'Min regional service share constraints'
    EQ_STRMX(R,I,L,L1)      'Max technology retrofit constraint'
    EQ_STRMN(R,I,L,L1)      'Min technology retrofit constraint'
    EQ_END(MR,INT)          'endgenous service-energy balance'
    EQ_OCC(R,I,L)           'operating capacity condition'
    EQ_STK(R,I,L)           'stock addition'
    EQ_STR(R,I,L,H)         'stock retrofit'
    EQ_STP(R,I,L)           'stock replacement'
    EQ_EMISS(R,I,M)         'emissions'
    EQ_GEC(MQ,MG)           'Emission constraint'
    EQ_TCE                  'Total energy system cost'
    EQ_DMPG(R,I,L,J,L1,J1)  'dummy equation for hourly power generation change'
;
EQ_SVC(R,I,J)$FL_IJ(R,I,J)..
    VD(R,I,J) =e= sum(L,(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
    VD.fx(R,I,J)$(not FL_IJ(R,I,J))=0;
EQ_SDC(R,I,J)$FL_NOTINT_J(J)..
    VD(R,I,J) =e= serv(R,I,J)+RES_SERV(R,I,J);
EQ_ENG(R,I,K)$FL_IK(R,I,K)..
    VE(R,I,K) =e= -sum(L,(1+xi(R,I,L,K))*e(R,I,L,K)*VX(R,I,L));
    VE.fx(R,I,K)$(not FL_IK(R,I,K))=0;
EQ_ESCMX(ME,MK)$(emax(ME,MK) ne inf)..
    emax(ME,MK) =g= sum((R,I)$M_ME(R,I,ME),sum(M_MK(MK,K),VE(R,I,K)));
EQ_ESCMN(ME,MK)$emin(ME,MK)..
    emin(ME,MK) =l= sum((R,I)$M_ME(R,I,ME),sum(M_MK(MK,K),VE(R,I,K)));
EQ_RTCMX(R,I,ML)$tumx(R,I,ML)..
    tumx(R,I,ML) =g= sum(L$M_ML(ML,L),VR(R,I,L));
EQ_RTCMN(R,I,ML)$tumn(R,I,ML)..
    tumn(R,I,ML) =l= sum(L$M_ML(ML,L),VR(R,I,L));
EQ_STCMX(R,I,L)$romx(R,I,L)..
    romx(R,I,L) =g= VS(R,I,L);
EQ_STCMN(R,I,L)$romn(R,I,L)..
    romn(R,I,L) =l= VS(R,I,L);
EQ_SRCMX(R,I,L,J)$thmx(R,I,L,J)..
    thmx(R,I,L,J)*VD(R,I,J)  =g= (1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L);
EQ_SRCMN(R,I,L,J)$thmn(R,I,L,J)..
    thmn(R,I,L,J)*VD(R,I,J)  =l= (1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L);
EQ_STGMX(R,I,L,O)$chmx(R,I,L,O)..
    chmx(R,I,L,O)*sum((L1,J)$(M_O(L1,J,O) and FL_ILJ(R,I,L1,J)),(1+phi(R,I,L1,J))*a(R,I,L1,J)*VX(R,I,L1)) =g= sum(J$(M_O(L,J,O) and FL_ILJ(R,I,L,J)),(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
EQ_STGMN(R,I,L,O)$(chmn(R,I,L,O) gt 0)..
    chmn(R,I,L,O)*sum((L1,J)$(M_O(L1,J,O) and FL_ILJ(R,I,L1,J)),(1+phi(R,I,L1,J))*a(R,I,L1,J)*VX(R,I,L1)) =l= sum(J$(M_O(L,J,O) and FL_ILJ(R,I,L,J)),(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
EQ_SGCMX(R,I,N,J)$ommx(R,I,N,J)..
    ommx(R,I,N,J)*VD(R,I,J)  =g= sum((L,J1)$(FL_IL(R,I,L) and M_N(L,J1,N)),(1+phi(R,I,L,J1))*a(R,I,L,J1)*VX(R,I,L));
EQ_SGCMN(R,I,N,J)$(ommn(R,I,N,J) gt 0)..
    ommn(R,I,N,J)*VD(R,I,J)  =l= sum((L,J1)$(FL_IL(R,I,L) and M_N(L,J1,N)),(1+phi(R,I,L,J1))*a(R,I,L,J1)*VX(R,I,L));
EQ_SWCMX(R,I,J)$((sgmx(R,I,J) lt 1) and FL_IJ(R,I,J))..
    sgmx(R,I,J)*sum((R2,I1),sum(L$FL_ILJ(R2,I1,L,J),(1+phi(R2,I1,L,J))*a(R2,I1,L,J)*VX(R2,I1,L))) =g= sum(L$FL_ILJ(R,I,L,J),(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
EQ_SWCMN(R,I,J)$(sgmn(R,I,J) and FL_IJ(R,I,J))..
    sgmn(R,I,J)*sum((R2,I1),sum(L$FL_ILJ(R2,I1,L,J),(1+phi(R2,I1,L,J))*a(R2,I1,L,J)*VX(R2,I1,L))) =l= sum(L$FL_ILJ(R,I,L,J),(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
EQ_STRMX(R,I,L,L1)$kamx(R,I,L,L1)..
    kamx(R,I,L,L1) =g= sum(H$FL_LH(R,L,H),VC(R,I,L,L1,H));
EQ_STRMN(R,I,L,L1)$kamn(R,I,L,L1)..
    kamn(R,I,L,L1) =l= sum(H$FL_LH(R,L,H),VC(R,I,L,L1,H));
EQ_END(MR,INT)$MR_INT(MR,INT)..
    sum((R,I,J)$(M_MR(R,I,MR) and FL_IJ(R,I,J) and FL_INTJ(INT,J)),VD(R,I,J)) =e= sum((R,I,K)$(M_MR(R,I,MR) and FL_IK(R,I,K) and FL_INTK(INT,K)),VE(R,I,K))+RES_END(MR,INT);
EQ_OCC(R,I,L)$FL_IL(R,I,L)..
    VX(R,I,L) =e= (1+gam(R,I,L))*(VS(R,I,L)-RES_OCC(R,I,L));
EQ_STK(R,I,L)$FL_IL(R,I,L)..
    VS(R,I,L) =e= sum(H$FL_LH(R,L,H),VSC(R,I,L,H))+(VR(R,I,L)+VP(R,I,L))*t_int;
EQ_STR(R,I,L,H)$(FL_IL(R,I,L) and FL_LH(R,L,H))..
$if %TECH_RETROFIT%==on     VSC(R,I,L,H) =e= ssc(R,I,L,H)+sum(L1$ML_RT(L1,L),VC(R,I,L1,L,H))-sum(L1$ML_RT(L,L1),VC(R,I,L,L1,H));
$if not %TECH_RETROFIT%==on VSC(R,I,L,H) =e= ssc(R,I,L,H);
EQ_STP(R,I,L)$FL_RP(R,I,L)..
    ssr(R,I,L) =g= VP(R,I,L);
EQ_EMISS(R,I,M)..
    VQ(R,I,M) =e= sum(K$FL_IK(R,I,K),gas(R,I,K,M)*VE(R,I,K));
EQ_GEC(MQ,MG)$(qmax(MQ,MG) ne inf)..
    qmax(MQ,MG) =g= sum(M$M_MG(M,MG),sum((R,I)$M_MQ(R,I,MQ),VQ(R,I,M)));
$ifthen.gen_band1 %gen_band%==on
Alias (EG,EG1);
EQ_EG(R,EG)..
    VG(R,EG) =e= sum((L,J)$(M_EG(EG,L,J) and FL_ILJ(R,'ELE',L,J)),(1+phi(R,'ELE',L,J))*a(R,'ELE',L,J)*VX(R,'ELE',L));
EQ_EGS(R,EG)$(egcost(R,EG) lt 0)..
    VG(R,EG) =g= VGS(R,EG);
EQ_EGMX(R,EG)$egmx(R,EG)..
    egmx(R,EG)*(1-eg_shr+eg_shr*sum(EG1,VG(R,EG1)))+RES_EGX(R,EG) =g= VG(R,EG);
EQ_EGMN(R,EG)$egmn(R,EG)..
    egmn(R,EG)*(1-eg_shr+eg_shr*sum(EG1,VG(R,EG1)))-RES_EGN(R,EG) =l= VG(R,EG);
$endif.gen_band1
$ifthen.cap_band1 %cap_band%==on
EQ_CPMX(R,EG)$cpmx(R,EG)..
    cpmx(R,EG)+RES_CPX(R,EG) =g= sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VS(R,'ELE',L));
EQ_CPMN(R,EG)$cpmn(R,EG)..
    cpmn(R,EG)-RES_CPN(R,EG) =l= sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VS(R,'ELE',L));
EQ_CPS(R,EG)$(cpcost(R,EG) lt 0)..
    sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VR(R,'ELE',L)) =g= VRS(R,EG);
$endif.cap_band1
$ifthen.prd_band1 %prd_band%==on
EQ_PGMX(R,PG)$pgmx(R,PG)..
    pgmx(R,PG)+RES_PGX(R,PG) =g= sum((I,L)$(M_PG(PG,I,L) and FL_IL(R,I,L)),VX(R,I,L));
EQ_PGMN(R,PG)$pgmn(R,PG)..
    pgmn(R,PG)-RES_PGN(R,PG) =l= sum((I,L)$(M_PG(PG,I,L) and FL_IL(R,I,L)),VX(R,I,L));
EQ_PGS(R,PG)$(pgcost(R,PG) lt 0)..
    sum((I,L)$(M_PG(PG,I,L) and FL_IL(R,I,L)),VX(R,I,L)) =g= VPGS(R,PG);
$endif.prd_band1
$ifthen.fsh_band1 %fsh_band%==on
* share of a fuel group in the energy input of all fuel groups of the region (the groups share their sectors)
Alias (FG,FG1);
EQ_FGMX(R,FG)$fgmx(R,FG)..
    fgmx(R,FG)*sum((FG1,I,K)$(M_FG(FG1,I,K) and FL_IK(R,I,K)),VE(R,I,K))+RES_FGX(R,FG) =g= sum((I,K)$(M_FG(FG,I,K) and FL_IK(R,I,K)),VE(R,I,K));
EQ_FGMN(R,FG)$fgmn(R,FG)..
    fgmn(R,FG)*sum((FG1,I,K)$(M_FG(FG1,I,K) and FL_IK(R,I,K)),VE(R,I,K))-RES_FGN(R,FG) =l= sum((I,K)$(M_FG(FG,I,K) and FL_IK(R,I,K)),VE(R,I,K));
EQ_FGS(R,FG)$(fgcost(R,FG) lt 0)..
    sum((I,K)$(M_FG(FG,I,K) and FL_IK(R,I,K)),VE(R,I,K)) =g= VFGS(R,FG);
$endif.fsh_band1
$ifthen.bld_band1 %bld_band%==on
Alias (BG,BG1);
EQ_BG(R,BG)..
    VB(R,BG) =e= sum((I,J,L)$(M_BG(BG,I,J,L) and FL_ILJ(R,I,L,J)),(1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L));
EQ_BGS(R,BG)$(bgcost(R,BG) lt 0)..
    VB(R,BG) =g= VBS(R,BG);
EQ_BGMX(R,BG)$bgmx(R,BG)..
    bgmx(R,BG)*sum((I,J)$sum(L$M_BG(BG,I,J,L),1),VD(R,I,J))+RES_BGX(R,BG) =g= VB(R,BG);
EQ_BGMN(R,BG)$bgmn(R,BG)..
    bgmn(R,BG)*sum((I,J)$sum(L$M_BG(BG,I,J,L),1),VD(R,I,J))-RES_BGN(R,BG) =l= VB(R,BG);
$endif.bld_band1
EQ_TCE..
    VTC =e= sum((R,I,L)$FL_IL(R,I,L),VX(R,I,L)*go(R,I,L))
            +sum((R,I,K)$FL_IK(R,I,K),VE(R,I,K)*ge(R,I,K))
            +sum((R,I,L)$FL_IL(R,I,L),cn(R,I,L)*VR(R,I,L)+cp(R,I,L)*VP(R,I,L))
$if %TECH_RETROFIT%==on +sum((R,I,L,L1)$FL_ILR(R,I,L,L1),sum(H$FL_LH(R,L,H),cr(R,I,L,L1,H)*VC(R,I,L,L1,H)))
            +sum((R,I,M),VQ(R,I,M)*sum(MG$M_MG(M,MG),sum(MQ$M_MQ(R,I,MQ),emtax(MQ,MG))))
$if %gen_band%==on +sum((R,ELE_CAP_VRE)$FL_IL(R,'ELE',ELE_CAP_VRE),RES_OCC(R,'ELE',ELE_CAP_VRE)*a(R,'ELE',ELE_CAP_VRE,'EE_YTL'))*eg_idc
$if %gen_band%==on +sum((R,EG),RES_EGX(R,EG)+RES_EGN(R,EG))*eg_pen+sum((R,EG),VG(R,EG)*max(0,egcost(R,EG))+VGS(R,EG)*min(0,egcost(R,EG)))
$if %cap_band%==on +sum((R,EG),RES_CPX(R,EG)+RES_CPN(R,EG))*cp_pen+sum((R,EG),sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VR(R,'ELE',L))*max(0,cpcost(R,EG))+VRS(R,EG)*min(0,cpcost(R,EG)))
$if %prd_band%==on +sum((R,PG),RES_PGX(R,PG)+RES_PGN(R,PG))*pg_pen+sum((R,PG),sum((I,L)$(M_PG(PG,I,L) and FL_IL(R,I,L)),VX(R,I,L))*max(0,pgcost(R,PG))+VPGS(R,PG)*min(0,pgcost(R,PG)))
$if %fsh_band%==on +sum((R,FG),RES_FGX(R,FG)+RES_FGN(R,FG))*fg_pen+sum((R,FG),sum((I,K)$(M_FG(FG,I,K) and FL_IK(R,I,K)),VE(R,I,K))*max(0,fgcost(R,FG))+VFGS(R,FG)*min(0,fgcost(R,FG)))
$if %bld_band%==on +sum((R,BG),RES_BGX(R,BG)+RES_BGN(R,BG))*bg_pen+sum((R,BG),VB(R,BG)*max(0,bgcost(R,BG))+VBS(R,BG)*min(0,bgcost(R,BG)))
            +sum((R,I,L,J,dummy2)$FL_DMPG2(R,I,L,J),DVPG(R,I,L,J,dummy2))*0.001;
EQ_DMPG(R,I,L,J,L1,J1)$FL_DMPG(R,I,L,J,L1,J1)..
    (1+phi(R,I,L,J))*a(R,I,L,J)*VX(R,I,L)+DVPG(R,I,L,J,'1') =e= (1+phi(R,I,L1,J1))*a(R,I,L1,J1)*VX(R,I,L1)+DVPG(R,I,L1,J1,'2');

Model AIMTechnology /
    EQ_SVC,EQ_SDC,EQ_ENG,
    EQ_ESCMX,EQ_ESCMN,EQ_SRCMX,EQ_SRCMN,EQ_RTCMX,EQ_RTCMN,EQ_STCMX,EQ_STCMN,EQ_SGCMX,EQ_SGCMN,EQ_SWCMX,EQ_SWCMN,EQ_STGMX,EQ_STGMN
$if %TECH_RETROFIT%==on EQ_STRMX,EQ_STRMN,
    EQ_END,
    EQ_OCC,
    EQ_STK,EQ_STR,EQ_STP,
    EQ_EMISS,EQ_GEC,
$if %gen_band%==on EQ_EG,EQ_EGS,EQ_EGMX,EQ_EGMN,
$if %cap_band%==on EQ_CPMX,EQ_CPMN,EQ_CPS,
$if %prd_band%==on EQ_PGMX,EQ_PGMN,EQ_PGS,
$if %fsh_band%==on EQ_FGMX,EQ_FGMN,EQ_FGS,
$if %bld_band%==on EQ_BG,EQ_BGS,EQ_BGMX,EQ_BGMN,
    EQ_TCE
    EQ_DMPG
    /
;
Parameter
    ve_l(R,I,K)         'total energy demand'
    vq_l(R,I,M)         'emissions'
    vs_l(R,I,L)         'stock capacity'
    vx_l(R,I,L)         'activity'
    vr_l(R,I,L)         'new installed capacity'
    vc_l(R,I,L,L,H)     'retrofit capacity'
    vp_l(R,I,L)         'replaced capacity'
    vserv_l(R,I,J)      'service supply'
    res_occ_l(R,I,L)    'slack variable for operating stock balance'
    res_och_l(R,I,L,H)  'slack variable for operating stock balance by age group'
    res_end_l(MR,INT)   'slack variable for input output balance'
    res_serv_l(R,I,J)   'slack variable for service demand'
    dvpg_l(R,I,L,J,dummy2) 'dummy variable for hourly power generation change'
    ssc_unload(R,I,L,H) 'stock with ages time series'
$if %gen_band%==on vg_l(R,EG)       'generation by group in PJ'
$if %gen_band%==on res_egx_l(R,EG)  'generation above the band in PJ'
$if %gen_band%==on res_egn_l(R,EG)  'generation below the band in PJ'
$if %bld_band%==on vb_l(R,BG)       'service output by share group in PJ'
$if %bld_band%==on res_bgx_l(R,BG)  'output above the share band in PJ'
$if %bld_band%==on res_bgn_l(R,BG)  'output below the share band in PJ'
    eq_eng_m(R,I,K)     'Marginal cost of energy'
    eq_svc_m(R,I,J)     'Marginal cost of service'
    eq_occ_m(R,I,L)     'Marginal cost of device operation'
    eq_stk_m(R,I,L)     'Marginal cost of device stock'
    eq_gec_m(MQ,MG)     'Marginal cost of emission'
    eq_rtcmx_m(R,I,ML)  'Marginal cost of new installation'
    cn_t(R,I,L)         'annualized initial cost'
    cr_t(R,I,L,L1,H)    'annualized capital cost of technology retrofit'
    cp_t(R,I,L)         'annualized capital cost of technology replacement'
    tax_t(MQ,MG)        'emission tax'
;
* default value
phi(R,I,L,J)$FL_ILJ(R,I,L,J)        =0;
xi(R,I,L,K)$FL_ILK(R,I,L,K)         =0;
serv(R,I,J)$sum(L,FL_ILJ(R,I,L,J))  =0;
sc(R,I,L,H)$FL_IL(R,I,L)            =0;
tax_2030                            =0;
cp_const                            =0;
year_inf                            =%endyr%;

* assign parameters
$batinclude %f_interp% emax 'ME,MK'     emax_t  'ME,MK'     'not K_EXRES(MK)'  
$batinclude %f_interp% a    'R,I,L,J'   an_t    'R,I,L,J'   'FL_ILJ(R,I,L,J)'
$batinclude %f_interp% e    'R,I,L,K'   en_t    'R,I,L,K'   'FL_ILK(R,I,L,K)'
$if %en_adj%==on e(R,I,L,K)$en_mul_t(R,I,L,K,'%calc_year%')=e(R,I,L,K)*en_mul_t(R,I,L,K,'%calc_year%');
$if %en_adj%==on e(R,I,L,K)$en_add_t(R,I,L,K,'%calc_year%')=e(R,I,L,K)+en_add_t(R,I,L,K,'%calc_year%');
$ifthen.gen_eff %gen_eff%==on
* Fuel inputs of power plants are scaled by generation group so that the average net efficiency (generation of the group
* in the previous year over the fuel input at the activity of that year) meets the IEA up to GEN_IEA_END
* (inc_prog/power/gen_iea.gms). The activity of the plants M_EGL exceeds the generation (by about 7% for coal), so the
* generation is taken from the band (vg_p). eg_effref is used where the previous year has no generation.
* The factor of GEN_IEA_END is kept in later years and fades with eg_effw_t.
egeff_gen(R,EG)     =vg_p(R,EG);
egeff_mix(R,EG)     =eg_effref(R,EG);
egeff_mix(R,EG)$(egeff_gen(R,EG) gt 1 and sum((L,K)$(M_EGL(EG,L) and M_EGK(EG,K) and FL_ILK(R,'ELE',L,K)),vx_p(R,'ELE',L)*e(R,'ELE',L,K)) lt 0)
                    =-egeff_gen(R,EG)/sum((L,K)$(M_EGL(EG,L) and M_EGK(EG,K) and FL_ILK(R,'ELE',L,K)),vx_p(R,'ELE',L)*e(R,'ELE',L,K));
egmul(R,EG)         =egmul_p(R,EG);
egmul(R,EG)$(eg_eff_t(R,EG,'%calc_year%') and egeff_mix(R,EG))=egeff_mix(R,EG)/eg_eff_t(R,EG,'%calc_year%');
e(R,'ELE',L,K)$(FL_ILK(R,'ELE',L,K) and sum(EG$(M_EGL(EG,L) and M_EGK(EG,K) and egmul(R,EG)),1))
                    =e(R,'ELE',L,K)*sum(EG$(M_EGL(EG,L) and M_EGK(EG,K)),1+(egmul(R,EG)-1)*eg_effw_t('%calc_year%'));
* the captured CO2 of plants with CCS follows the fuel input, so that the capture rate is kept
e(R,'ELE',L,K_EGCO2)$(FL_ILK(R,'ELE',L,K_EGCO2) and sum(EG$(M_EGL(EG,L) and egmul(R,EG)),1))
                    =e(R,'ELE',L,K_EGCO2)*sum(EG$M_EGL(EG,L),1+(egmul(R,EG)-1)*eg_effw_t('%calc_year%'));
$endif.gen_eff
$batinclude %f_interp% romx 'R,I,L'     romx_t  'R,I,L'     'FL_IL(R,I,L)'
$batinclude %f_interp% romn 'R,I,L'     romn_t  'R,I,L'     'FL_IL(R,I,L)'
$batinclude %f_interp% phi  'R,I,L,J'   phi_t   'R,I,L,J'   'FL_ILJ(R,I,L,J)'
$batinclude %f_interp% xi   'R,I,L,K'   xi_t    'R,I,L,K'   'FL_ILK(R,I,L,K)'
$batinclude %f_interp% thmx 'R,I,L,J'   thmx_t  'R,I,L,J'   'FL_ILJ(R,I,L,J)'
$batinclude %f_interp% thmn 'R,I,L,J'   thmn_t  'R,I,L,J'   'FL_ILJ(R,I,L,J)'
$batinclude %f_interp% chmx 'R,I,L,O'   chmx_t  'R,I,L,O'   'FL_ILO(R,I,L,O)'
$batinclude %f_interp% chmn 'R,I,L,O'   chmn_t  'R,I,L,O'   'FL_ILO(R,I,L,O)'
$batinclude %f_interp% emin 'ME,MK'     emin_t  'ME,MK'     1
$batinclude %f_interp% ommx 'R,I,N,J'   ommx_t  'R,I,N,J'   'FL_INJ(R,I,N,J)'  
$batinclude %f_interp% ommn 'R,I,N,J'   ommn_t  'R,I,N,J'   'FL_INJ(R,I,N,J)'
$batinclude %f_interp% sgmx 'R,I,J'     sgmx_t  'R,I,J'     'FL_IJ(R,I,J)'
$batinclude %f_interp% sgmn 'R,I,J'     sgmn_t  'R,I,J'     'FL_IJ(R,I,J)'
$batinclude %f_interp% kamx 'R,I,L,L1'  kamx_t  'R,I,L,L1'  'FL_ILR(R,I,L,L1)'
$batinclude %f_interp% kamn 'R,I,L,L1'  kamn_t  'R,I,L,L1'  'FL_ILR(R,I,L,L1)'
$batinclude %f_interp% bn   'R,I,L'     bn_t    'R,I,L'     'FL_IL(R,I,L)'
$batinclude %f_interp% br   'R,I,L,L1'  br_t    'R,I,L,L1'  'FL_ILR(R,I,L,L1)'
$batinclude %f_interp% bp   'R,I,L'     bp_t    'R,I,L'     'FL_RP(R,I,L)'
$batinclude %f_interp% go   'R,I,L'     go_t    'R,I,L'     'FL_IL(R,I,L)'
$batinclude %f_interp% ge   'R,I,K'     ge_t    'R,I,K'     'FL_IK(R,I,K)'
$batinclude %f_interp% gas  'R,I,K,M'   gas_t   'R,I,K,M'   'FL_IK(R,I,K)'
$batinclude %f_interp% scn  'R,I,L'     scn_t   'R,I,L'     'FL_IL(R,I,L)'
$batinclude %f_interp% scr  'R,I,L,L1'  scr_t   'R,I,L,L1'  'FL_ILR(R,I,L,L1)'
$batinclude %f_interp% scp  'R,I,L'     scp_t   'R,I,L'     'FL_RP(R,I,L)'

serv(R,I,J)$(FL_IJ(R,I,J) and FL_NOTINT_J(J))                   =serv_t(R,I,J,'%calc_year%');
gam(R,I,L)$FL_IL(R,I,L)                                         =gam_t(R,I,L,'%calc_year%');
t_y                                                             =%calc_year%;
t_int                                                           =%T_INT%;
FL_LH(R,L,H)$(v_year(H) le t_y and v_year(H) ge t_y-tn(R,L))    =yes;
cn(R,I,L)$FL_IL(R,I,L)                                          =bn(R,I,L)*(1-scn(R,I,L))*alpha(R,I,L)*exp(tn(R,L)*log(1+alpha(R,I,L)))/(exp(tn(R,L)*log(1+alpha(R,I,L)))-1)*t_int;
cn_t(R,I,L)$FL_IL(R,I,L)                                        =cn(R,I,L)/t_int;
tr(R,L,H)$FL_LH(R,L,H)                                          =max(1,tn(R,L)-(t_y-v_year(H)));
cr(R,I,L,L1,H)$(FL_ILR(R,I,L,L1) and FL_LH(R,L,H))              =br(R,I,L,L1)*(1-scr(R,I,L,L1))*alpha(R,I,L1)*exp(tr(R,L,H)*log(1+alpha(R,I,L1)))/(exp(tr(R,L,H)*log(1+alpha(R,I,L1)))-1)*t_int;
cr_t(R,I,L,L1,H)$(FL_ILR(R,I,L,L1) and FL_LH(R,L,H))            =cr(R,I,L,L1,H)/t_int;
cp(R,I,L)$FL_RP(R,I,L)                                          =bp(R,I,L)*(1-scp(R,I,L))*alpha(R,I,L)*exp(tn(R,L)*log(1+alpha(R,I,L)))/(exp(tn(R,L)*log(1+alpha(R,I,L)))-1)*t_int;
cp_t(R,I,L)$FL_RP(R,I,L)                                        =cp(R,I,L)/t_int;

* update cohort information
age(H)$(%calc_year% gt v_year(H))                               =%calc_year%-v_year(H);
ssc(R,I,L,H)$(%calc_year% eq %start_year% and FL_IL(R,I,L))     =sc_base(R,I,L,H);
ssc(R,I,L,H)$(%calc_year% gt %start_year% and FL_IL(R,I,L))     =sc_load(R,I,L,H);
ssr(R,I,L)$FL_RP(R,I,L)                                         =sum(H$(age(H) ge tn(R,L)),ssc(R,I,L,H));
ssc(R,I,L,H)$(%calc_year% gt %start_year% and FL_IL(R,I,L) and age(H) ge tn(R,L))=0;

$ifthen.weibull %weibull%==on
beta(L)=3;
ssc(R,I,L,H)$(%calc_year% gt 2025 and v_year(H) gt 2025 and tn(R,L) gt 1 and age(H) gt 0 and FL_IL(R,I,L) and exp(-1*(age(H)/tn(R,L)**beta(L))) gt 0.001)=sc_load(R,I,L,H)*exp(-1*(age(H)/tn(R,L)**beta(L)))/exp(-1*((age(H)-t_int)/tn(R,L)**beta(L)));
$endif.weibull

* update maximum installation capacity where maximum stock capacity decreases during the calculation period
essc(R,I,L_CAPDEC,YEAR)$(FL_IL(R,I,L_CAPDEC) and v_year(YEAR) ge %calc_year%)   =sum(H$(v_year(YEAR)-v_year(H) le tn(R,L_CAPDEC)),ssc(R,I,L_CAPDEC,H));
tumx_dec(R,I,L_CAPDEC)$FL_IL(R,I,L_CAPDEC)                                      =smin(YEAR$(v_year(YEAR) gt %calc_year% and v_year(YEAR) le %calc_year%+tn(R,L_CAPDEC)),romx_t(R,I,L_CAPDEC,YEAR)-essc(R,I,L_CAPDEC,YEAR))/t_int;
tumx_dec(R,I,L_CAPDEC)$(FL_IL(R,I,L_CAPDEC) and tumx_dec(R,I,L_CAPDEC) le 0)    =eps;

tumx(R,I,ML)$sum(L$M_ML(ML,L),FL_IL(R,I,L))                     =tumx_t(R,I,ML,'%calc_year%');
tumx(R,I,ML)$(sum(L_CAPDEC$M_ML(ML,L_CAPDEC),FL_IL(R,I,L_CAPDEC) and tumx_dec(R,I,L_CAPDEC)) and not tumx(R,I,ML)) =sum(L_CAPDEC$M_ML(ML,L_CAPDEC),tumx_dec(R,I,L_CAPDEC));
tumn(R,I,ML)$sum(L$M_ML(ML,L),FL_IL(R,I,L))                     =tumn_t(R,I,ML,'%calc_year%');

$if %gen_band%==on egmx(R,EG)                                   =egmx_t(R,EG,'%calc_year%');
$if %gen_band%==on egmn(R,EG)                                   =egmn_t(R,EG,'%calc_year%');
* after the last year of the band its marginal values are kept as cost adjustments
$if %gen_band%==on egcost(R,EG)                                 =egadj_p(R,EG)*eg_adj_t('%calc_year%')$(not sum(EG1,egmx(R,EG1)));
* the same for the capacity band of wind and solar power, whose adjustment applies to new capacity
$if %cap_band%==on cpmx(R,EG)                                   =cpmx_t(R,EG,'%calc_year%');
$if %cap_band%==on cpmn(R,EG)                                   =cpmn_t(R,EG,'%calc_year%');
$if %cap_band%==on cpcost(R,EG)                                 =cpadj_p(R,EG)*cp_adj_t('%calc_year%')$(not cp_on_t('%calc_year%'));
* the same for the production band of fossil fuels, whose adjustment applies to production
$if %prd_band%==on pgmx(R,PG)                                   =pgmx_t(R,PG,'%calc_year%');
$if %prd_band%==on pgmn(R,PG)                                   =pgmn_t(R,PG,'%calc_year%');
$if %prd_band%==on pgcost(R,PG)                                 =pgadj_p(R,PG)*pg_adj_t('%calc_year%')$(not pg_on_t('%calc_year%'));
* the same for the fuel share band, whose adjustment applies to the energy input of the fuel group;
* the share limits of the devices of L_FGREL (for example blending) are released in the years of the band
$if %fsh_band%==on fgmx(R,FG)                                   =fgmx_t(R,FG,'%calc_year%');
$if %fsh_band%==on fgmn(R,FG)                                   =fgmn_t(R,FG,'%calc_year%');
$if %fsh_band%==on fgcost(R,FG)                                 =fgadj_p(R,FG)*fg_adj_t('%calc_year%')$(not fg_on_t('%calc_year%'));
$if %fsh_band%==on thmx(R,I,L_FGREL,J)$fg_on_t('%calc_year%')   =0;
* after the band the upper share limits of these devices are at least the shares of the last year of the band
$if %fsh_band%==on thmx(R,I,L_FGREL,J)$(thmx(R,I,L_FGREL,J) and not fg_on_t('%calc_year%')) =max(thmx(R,I,L_FGREL,J),thref_p(R,I,L_FGREL,J));
* the idle share of wind and solar power in that year is carried over in the same way
$if %gen_band%==on gam(R,'ELE',ELE_CAP_VRE)$(FL_IL(R,'ELE',ELE_CAP_VRE) and not sum(EG1,egmx(R,EG1))) =(1+gam(R,'ELE',ELE_CAP_VRE))*(1-sum(EG$M_EGCAP(EG,ELE_CAP_VRE),egidle_p(R,EG))*eg_adj_t('%calc_year%'))-1;
emtax(MQ,MG)                                                    =emtax_t(MQ,MG,'%calc_year%');
$if %ndc_cont%==on $ife %calc_year%>2030 $include '%1/inc_prog/ndc_cont.gms'
$if %keep_carpri%==on emtax('%gas_sector%','%gas_type%')$(%calc_year% gt %cp_const_y%)=cp_const;
qmax(MQ,MG)                                                     =qmax_t(MQ,MG,'%calc_year%');
emax_ex(ME,MK)$(K_EXRES(MK) and %calc_year% eq %start_year%)    =emax_t(ME,MK,'%start_year%');
emax(ME,MK)$(K_EXRES(MK) and %calc_year% eq %start_year%)       =emax_t(ME,MK,'%start_year%');
emax_ex(ME,MK)$(K_EXRES(MK) and %calc_year% gt %start_year%)    =emax_ex_load(ME,MK);
emax(ME,MK)$(K_EXRES(MK) and %calc_year% gt %start_year%)       =emax_ex_y_load(ME,MK);


$if %techgrowth_con%==on  $ife not %calc_year%==%start_year% $include '%prog_dir%/inc_prog/techgrowth.gms';

* optional wrapper-side updates of the parameters of this year
$if exist '%prog_dir%/inc_prog/calc_presolve.gms' $include '%prog_dir%/inc_prog/calc_presolve.gms'

* limits on power supply which can conflict with the band are released in its years
$if %gen_band%==on emax(ME,MK_EG)$eg_relax_t('%calc_year%')     =inf;
$if %gen_band%==on emin(ME,MK_EG)$eg_relax_t('%calc_year%')     =0;

$ifthen.bld_band3 %bld_band%==on
bgmx(R,BG)                                                      =bgmx_t(R,BG,'%calc_year%');
bgmn(R,BG)                                                      =bgmn_t(R,BG,'%calc_year%');
* after the last year of the band its marginal values are kept as cost adjustments
bgcost(R,BG)                                                    =bgadj_p(R,BG)*bg_adj_t('%calc_year%')$(not bg_on_t('%calc_year%'));
* other limits in the sectors of the groups are released in the years of the band, and only the devices of the band can be installed
ommx(R,I_BG,N,J)$bg_on_t('%calc_year%')                         =0;
ommn(R,I_BG,N,J)$bg_on_t('%calc_year%')                         =0;
thmx(R,I_BG,L,J)$bg_on_t('%calc_year%')                         =0;
thmn(R,I_BG,L,J)$bg_on_t('%calc_year%')                         =0;
chmx(R,I_BG,L,O)$bg_on_t('%calc_year%')                         =0;
chmn(R,I_BG,L,O)$bg_on_t('%calc_year%')                         =0;
romx(R,I_BG,L)$bg_on_t('%calc_year%')                           =0;
romn(R,I_BG,L)$bg_on_t('%calc_year%')                           =0;
tumx(R,I_BG,ML)$bg_on_t('%calc_year%')                          =0;
tumn(R,I_BG,ML)$bg_on_t('%calc_year%')                          =0;
VR.up(R,I_BG,L_BGBAN)$(FL_IL(R,I_BG,L_BGBAN) and bg_on_t('%calc_year%'))=0;
$if %trs_ban%==on VR.up(R,I,L_TRBAN)$(FL_IL(R,I,L_TRBAN) and trban_on_t('%calc_year%'))=0;
VBS.up(R,BG)                                                    =bgref_p(R,BG);
$endif.bld_band3

* bound settings

RES_END.up(MR,INT)$MR_INT(MR,INT)                               =res_end_up(MR,INT,'%calc_year%');
RES_OCC.fx(R,'ELE',ELE_CAP_VRE)                                 =0;
$if %gen_band%==on RES_OCC.up(R,'ELE',ELE_CAP_VRE)$eg_relax_t('%calc_year%')=inf;
$if %gen_band%==on VGS.up(R,EG)                                 =egref_p(R,EG);
$if %cap_band%==on VRS.up(R,EG)                                 =cpref_p(R,EG);
$if %prd_band%==on VPGS.up(R,PG)                                =pgref_p(R,PG);
$if %fsh_band%==on VFGS.up(R,FG)                                =fgref_p(R,FG);
VP.fx(R,I,L)$(FL_IL(R,I,L) and not FL_RP(R,I,L))                =0;
$if %reg_mode%==GLOBAL  VE.lo(R,I,K)$FL_IK(R,I,K)               =0;
$if %reg_mode%==JPN     VE.lo(R,I,K)$FL_NOTINT_K(K)             =0;
$if %reg_mode%==JPN     VE.lo(R,'CCS','T_OIL')                  =-inf;
VE.lo(R,'H_H','CCUM0')                                          =-inf;
* VC.fx(R,I,L,L1,H)$(FL_IL(R,I,L) and not ML_RT(L,L1) and FL_LH(R,L,H))=0;

* assign initial values
VE.l(R,I,K)$FL_IK(R,I,K)                =ve_p(R,I,K);
VQ.l(R,I,M)                             =vq_p(R,I,M);
VS.l(R,I,L)$FL_IL(R,I,L)                =vs_p(R,I,L);
VX.l(R,I,L)$FL_IL(R,I,L)                =vx_p(R,I,L);
VR.l(R,I,L)$FL_IL(R,I,L)                =vr_p(R,I,L);
VP.l(R,I,L)$FL_RP(R,I,L)                =ssr(R,I,L);
VD.l(R,I,J)$FL_IJ(R,I,J)                =vserv_p(R,I,J);
RES_OCC.l(R,I,L)$FL_IL(R,I,L)           =res_occ_p(R,I,L);
RES_END.l(MR,INT)$MR_INT(MR,INT)        =res_end_p(MR,INT);
RES_SERV.l(R,I,J)$FL_IJ(R,I,J)          =res_serv_p(R,I,J);
DVPG.l(R,I,L,J,dummy2)$FL_ILJ(R,I,L,J)  =dvpg_p(R,I,L,J,dummy2);

* optimization

AIMTechnology.optfile  =1;
AIMTechnology.holdfixed=1;
Solve AIMTechnology minimizing VTC using LP;
if(AIMTechnology.modelstat>2,
    year_inf=%calc_year%;
);
$if %nonCO2pricing%==on $include '%1/inc_prog/nonCO2FFIpricing.gms'
$if %CPregdiff%==on     $batinclude '%1/inc_prog/cpregdiff.gms' %1
$if %CP_curpol_ELV2%==on    $batinclude '%1/inc_prog/cpregdiff2.gms' %1

* output parameters

$if %TECH_RETROFIT%==on     sc(R,I,L,H)$(FL_IL(R,I,L) and FL_LH(R,L,H))=ssc(R,I,L,H)+sum(L1$ML_RT(L1,L),VC.l(R,I,L1,L,H))-sum(L1$ML_RT(L,L1),VC.l(R,I,L,L1,H));
$if not %TECH_RETROFIT%==on sc(R,I,L,H)$(FL_IL(R,I,L) and FL_LH(R,L,H))=ssc(R,I,L,H);
sc(R,I,L,'%calc_year%')$FL_IL(R,I,L)=VR.l(R,I,L)+VP.l(R,I,L)+ssc(R,I,L,'%calc_year%')$(%calc_year% eq %start_year%);
$if %interval5%==on sc(R,I,L,H)$(FL_IL(R,I,L) and %calc_year% gt %interval5start% and v_year(H) le %calc_year% and v_year(H) gt %calc_year%-5)=VR.l(R,I,L)+VP.l(R,I,L);
ve_l(R,I,K)$FL_IK(R,I,K)            =VE.l(R,I,K);
vq_l(R,I,M)                         =VQ.l(R,I,M);
vs_l(R,I,L)$FL_IL(R,I,L)            =VS.l(R,I,L);
vx_l(R,I,L)$FL_IL(R,I,L)            =VX.l(R,I,L);
vr_l(R,I,L)$FL_IL(R,I,L)            =VR.l(R,I,L);
$if %TECH_RETROFIT%==on     vc_l(R,I,L,L1,H)$(FL_ILR(R,I,L,L1) and FL_LH(R,L,H))=VC.l(R,I,L,L1,H);
$if not %TECH_RETROFIT%==on vc_l(R,I,L,L1,H)$(FL_ILR(R,I,L,L1) and FL_LH(R,L,H))=0;
vp_l(R,I,L)$FL_RP(R,I,L)            =VP.l(R,I,L);
vserv_l(R,I,J)$FL_IJ(R,I,J)         =VD.l(R,I,J);
res_occ_l(R,I,L)$FL_IL(R,I,L)       =RES_OCC.l(R,I,L);
res_end_l(MR,INT)$MR_INT(MR,INT)    =RES_END.l(MR,INT);
res_serv_l(R,I,J)$FL_IJ(R,I,J)      =RES_SERV.l(R,I,J);
dvpg_l(R,I,L,J,dummy2)$FL_ILJ(R,I,L,J)=DVPG.l(R,I,L,J,dummy2);
$if %gen_band%==on vg_l(R,EG)       =VG.l(R,EG);
$if %gen_band%==on res_egx_l(R,EG)  =RES_EGX.l(R,EG);
$if %gen_band%==on res_egn_l(R,EG)  =RES_EGN.l(R,EG);
$ifthen.gen_band2 %gen_band%==on
egadj_raw(R,EG)                     =EQ_EGMX.m(R,EG)+EQ_EGMN.m(R,EG)-eg_shr*sum(EG1,egmx(R,EG1)*EQ_EGMX.m(R,EG1)+egmn(R,EG1)*EQ_EGMN.m(R,EG1));
egadj(R,EG)                         =egadj_p(R,EG);
egref(R,EG)                         =egref_p(R,EG);
egidle(R,EG)                        =egidle_p(R,EG);
egidle(R,EG)$sum(EG1,egmx(R,EG1))   =0;
egidle(R,EG)$(eg_adjmax and sum(EG1,egmx(R,EG1)) and sum(L$M_EGCAP(EG,L),a(R,'ELE',L,'EE_YTL')*VS.l(R,'ELE',L)))
                                    =sum(L$M_EGCAP(EG,L),a(R,'ELE',L,'EE_YTL')*RES_OCC.l(R,'ELE',L))/sum(L$M_EGCAP(EG,L),a(R,'ELE',L,'EE_YTL')*VS.l(R,'ELE',L));
egref(R,EG)$sum(EG1,egmx(R,EG1))    =VG.l(R,EG);
* the limit applies only where the band is not met because the marginal value is then the penalty
eg_mgmx(R,EG)                       =EQ_EGMX.m(R,EG);
eg_mgmn(R,EG)                       =EQ_EGMN.m(R,EG);
eg_mgmx(R,EG)$(RES_EGX.l(R,EG) gt 1e-4)=max(-eg_adjmax,min(eg_adjmax,EQ_EGMX.m(R,EG)));
eg_mgmn(R,EG)$(RES_EGN.l(R,EG) gt 1e-4)=max(-eg_adjmax,min(eg_adjmax,EQ_EGMN.m(R,EG)));
egadj(R,EG)$sum(EG1,egmx(R,EG1))    =(eg_mgmx(R,EG)+eg_mgmn(R,EG)-eg_shr*sum(EG1,egmx(R,EG1)*eg_mgmx(R,EG1)+egmn(R,EG1)*eg_mgmn(R,EG1)))$eg_adjmax;
$endif.gen_band2
$ifthen.cap_band2 %cap_band%==on
vcp_l(R,EG)                         =sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VS.l(R,'ELE',L));
res_cpx_l(R,EG)                     =RES_CPX.l(R,EG);
res_cpn_l(R,EG)                     =RES_CPN.l(R,EG);
cpadj(R,EG)                         =cpadj_p(R,EG);
cpref(R,EG)                         =cpref_p(R,EG);
if(cp_on_t('%calc_year%'),
* the limit applies only where the band is not met because the marginal value is then the penalty
    cp_mgmx(R,EG)                   =EQ_CPMX.m(R,EG);
    cp_mgmn(R,EG)                   =EQ_CPMN.m(R,EG);
    cp_mgmx(R,EG)$(RES_CPX.l(R,EG) gt 1e-4)=max(-cp_adjmax,min(cp_adjmax,EQ_CPMX.m(R,EG)));
    cp_mgmn(R,EG)$(RES_CPN.l(R,EG) gt 1e-4)=max(-cp_adjmax,min(cp_adjmax,EQ_CPMN.m(R,EG)));
    cpadj(R,EG)                     =(cp_mgmx(R,EG)+cp_mgmn(R,EG))$cp_adjmax;
    cpref(R,EG)                     =sum(L$(M_EGCAP(EG,L) and FL_IL(R,'ELE',L)),VR.l(R,'ELE',L));
);
$endif.cap_band2
$ifthen.prd_band2 %prd_band%==on
vpg_l(R,PG)                         =sum((I,L)$(M_PG(PG,I,L) and FL_IL(R,I,L)),VX.l(R,I,L));
res_pgx_l(R,PG)                     =RES_PGX.l(R,PG);
res_pgn_l(R,PG)                     =RES_PGN.l(R,PG);
pgadj(R,PG)                         =pgadj_p(R,PG);
pgref(R,PG)                         =pgref_p(R,PG);
if(pg_on_t('%calc_year%'),
* the limit applies only where the band is not met because the marginal value is then the penalty
    pg_mgmx(R,PG)                   =EQ_PGMX.m(R,PG);
    pg_mgmn(R,PG)                   =EQ_PGMN.m(R,PG);
    pg_mgmx(R,PG)$(RES_PGX.l(R,PG) gt 1e-4)=max(-pg_adjmax,min(pg_adjmax,EQ_PGMX.m(R,PG)));
    pg_mgmn(R,PG)$(RES_PGN.l(R,PG) gt 1e-4)=max(-pg_adjmax,min(pg_adjmax,EQ_PGMN.m(R,PG)));
* All regions are held by the band so that the level of the fuel price is not set by the band: the production-weighted mean
* of the marginal values is taken out so that only the differences among regions are carried over. Regions outside the band
* (production capacity too small or none) get no adjustment.
    pg_ok(R,PG)                     =1$(pgmx(R,PG) and RES_PGX.l(R,PG) le 1e-4 and RES_PGN.l(R,PG) le 1e-4);
    pg_mean(PG)                     =0;
    pg_mean(PG)$(pg_norm and sum(R$pg_ok(R,PG),vpg_l(R,PG)))=sum(R$pg_ok(R,PG),(pg_mgmx(R,PG)+pg_mgmn(R,PG))*vpg_l(R,PG))/sum(R$pg_ok(R,PG),vpg_l(R,PG));
    pgadj(R,PG)                     =(max(-pg_adjmax,min(pg_adjmax,pg_mgmx(R,PG)+pg_mgmn(R,PG)-pg_mean(PG)))$pg_ok(R,PG))$pg_adjmax;
    pgref(R,PG)                     =vpg_l(R,PG);
);
$endif.prd_band2
$ifthen.fsh_band2 %fsh_band%==on
vfg_l(R,FG)                         =sum((I,K)$(M_FG(FG,I,K) and FL_IK(R,I,K)),VE.l(R,I,K));
res_fgx_l(R,FG)                     =RES_FGX.l(R,FG);
res_fgn_l(R,FG)                     =RES_FGN.l(R,FG);
fgadj(R,FG)                         =fgadj_p(R,FG);
fgref(R,FG)                         =fgref_p(R,FG);
thref(R,I,L_FGREL,J)$FL_ILJ(R,I,L_FGREL,J) =thref_p(R,I,L_FGREL,J);
if(fg_on_t('%calc_year%'),
* the limit applies only where the band is not met because the marginal value is then the penalty
    fg_mgmx(R,FG)                   =EQ_FGMX.m(R,FG);
    fg_mgmn(R,FG)                   =EQ_FGMN.m(R,FG);
    fg_mgmx(R,FG)$(RES_FGX.l(R,FG) gt 1e-4)=max(-fg_adjmax,min(fg_adjmax,EQ_FGMX.m(R,FG)));
    fg_mgmn(R,FG)$(RES_FGN.l(R,FG) gt 1e-4)=max(-fg_adjmax,min(fg_adjmax,EQ_FGMN.m(R,FG)));
* the input of every group is also in the total of the shares, as in the share band of buildings
    fgadj(R,FG)                     =(max(-fg_adjmax,min(fg_adjmax,fg_mgmx(R,FG)+fg_mgmn(R,FG)
                                        -sum(FG1,fgmx(R,FG1)*fg_mgmx(R,FG1)+fgmn(R,FG1)*fg_mgmn(R,FG1)))))$fg_adjmax;
    fgref(R,FG)                     =vfg_l(R,FG);
    thref(R,I,L_FGREL,J)$(FL_ILJ(R,I,L_FGREL,J) and VD.l(R,I,J) gt 0)
                                    =(1+phi(R,I,L_FGREL,J))*a(R,I,L_FGREL,J)*VX.l(R,I,L_FGREL)/VD.l(R,I,J)+1e-4;
);
$endif.fsh_band2
$ifthen.bld_band2 %bld_band%==on
vb_l(R,BG)                          =VB.l(R,BG);
res_bgx_l(R,BG)                     =RES_BGX.l(R,BG);
res_bgn_l(R,BG)                     =RES_BGN.l(R,BG);
bgadj(R,BG)                         =bgadj_p(R,BG);
bgref(R,BG)                         =bgref_p(R,BG);
bg_mgmx(R,BG)                       =EQ_BGMX.m(R,BG);
bg_mgmn(R,BG)                       =EQ_BGMN.m(R,BG);
bg_mgmx(R,BG)$(RES_BGX.l(R,BG) gt 1e-4)=max(-bg_adjmax,min(bg_adjmax,EQ_BGMX.m(R,BG)));
bg_mgmn(R,BG)$(RES_BGN.l(R,BG) gt 1e-4)=max(-bg_adjmax,min(bg_adjmax,EQ_BGMN.m(R,BG)));
if(bg_on_t('%calc_year%'),
    bgref(R,BG)                     =VB.l(R,BG);
    bgadj(R,BG)                     =0;
    bgadj(R,BGF)$bg_adjmax          =bg_mgmx(R,BGF)+bg_mgmn(R,BGF)
        -sum(BG1$(BGF(BG1) and sum((I,J)$(sum(L$M_BG(BGF,I,J,L),1) and sum(L$M_BG(BG1,I,J,L),1)),1)),bgmx(R,BG1)*bg_mgmx(R,BG1)+bgmn(R,BG1)*bg_mgmn(R,BG1));
);
$endif.bld_band2
ssc_unload(R,I,L,H)$(FL_IL(R,I,L) and v_year(H) le %calc_year%) $=ssc(R,I,L,H);
eq_eng_m(R,I,K)$FL_IK(R,I,K)        =EQ_ENG.m(R,I,K);
eq_svc_m(R,I,J)$FL_IJ(R,I,J)        =EQ_SVC.m(R,I,J);
eq_occ_m(R,I,L)$FL_IL(R,I,L)        =EQ_OCC.m(R,I,L);
eq_stk_m(R,I,L)$FL_IL(R,I,L)        =EQ_STK.m(R,I,L);
eq_gec_m(MQ,MG)                     =EQ_GEC.m(MQ,MG);
eq_rtcmx_m(R,I,ML)$sum(M_ML(ML,L),FL_IL(R,I,L)) =EQ_RTCMX.m(R,I,ML); 
tax_t(MQ,MG)                        =emtax(MQ,MG);
$if %ndc_cont%==on tax_2030$(%calc_year% eq 2030)              =smax((MQ,MG),eq_gec_m(MQ,MG)); 
$if %keep_carpri%==on cp_const$(%calc_year% eq %cp_const_y%)   =smax((MQ,MG),eq_gec_m(MQ,MG)); 
vsw(R,I,L)$FL_IL(R,I,L)             =VS.l(R,I,L)-(VR.l(R,I,L)+VP.l(R,I,L))*t_int;
vswr(R,I,L)$FL_IL(R,I,L)            =VS.l(R,I,L);

* update exhaustible resources potential
emax_ex(ME,MK)$K_EXRES(MK)          =max(0,emax_ex(ME,MK)-sum(M_MK(MK,K),sum((R,I)$(M_ME(R,I,ME) and FL_IK(R,I,K)),VE.l(R,I,K)))*t_int);
emax_ex_y(ME,MK)$K_EXRES(MK)        =emax_ex(ME,MK)/t_int;

* optional wrapper-side updates after the solve
$if exist '%prog_dir%/inc_prog/calc_postsolve.gms' $include '%prog_dir%/inc_prog/calc_postsolve.gms'


* output scenario solution summary

file out_stat /'%outputdir%/modelstat/summary/%scen_id%.txt'/
if(year_inf lt %endyr%, 
    put out_stat;
    put '%scen_name%,Infeasible,' year_inf:4:0 ',%scen_base%,%scen_cpol%,%scen_soceco%,%scen_techpol%,%scen_other%';
    putclose out_stat;
    );
if(%calc_year% eq %endyr%, 
    put out_stat;
    put '%scen_name%,Optimal,' year_inf:4:0 ',%scen_base%,%scen_cpol%,%scen_soceco%,%scen_techpol%,%scen_other%';
    putclose out_stat;
    );

* output primary result file

execute_unload '%outputdir%/gams_output/gdx_primary/%scen_name%/%calc_year%.gdx'
$include '%prog_dir%/inc_prog/gdxoutparam.gms'
;