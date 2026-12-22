package iit.hdLims.ar.vo;

import iit.hdLims.cm.vo.CommonVO;
import iit.hdLims.util.JacksonView;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonView;

/**
 * 실험 의뢰
 */
@JsonIgnoreProperties(ignoreUnknown = true)
public class ArReqVO extends CommonVO {
    @JsonView(JacksonView.Pulbic.class)
    private String reqNo; /* 의뢰번호                 VARCHAR2(9)    */
    private String reqTitle; /* 의뢰제목                 VARCHAR2(200)  */
    private String reqUserId; /* 의뢰담당자ID             VARCHAR2(20)   */
    private String reqUserNm; /* 의뢰담당자명             VARCHAR2(20)   */
    private String refUser1Id; /* 참조담당자1ID            VARCHAR2(20)   */
    private String refUser2Id; /* 참조담당자2ID            VARCHAR2(20)   */
    private String refUser1Nm; /* 참조담당자1명            VARCHAR2(20)   */
    private String refUser2Nm; /* 참조담당자2명            VARCHAR2(20)   */
    private String spclCmt; /* 특이사항                 VARCHAR2(1000) */
    private String reqDeptCd; /* 의뢰부서코드             VARCHAR2(20)   */
    private String reqDeptNm; /* 의뢰부서명             VARCHAR2(20)   */
    private String reqDt; /* 의뢰일자                 VARCHAR2(10)   */
    private String refDept1Cd; /* 참조부서1코드            VARCHAR2(20)   */
    private String refDept2Cd; /* 참조부서2코드            VARCHAR2(20)   */
    private String entpNm; /* 업체명                   VARCHAR2(50)   */
    private String entpChrg; /* 업체담당자               VARCHAR2(20)   */
    private String entpChrgTel; /* 업체연락처               VARCHAR2(20)   */
    private String entpAddr; /* 업체소재지               VARCHAR2(200)  */
    private String entpCeo; /* 업체대표자명             VARCHAR2(20)   */
    private String entpTel; /* 업체전화번호             VARCHAR2(20)   */
    private String entpFax; /* 업체FAX                  VARCHAR2(20)   */
    private String entpRegNo; /* 영업허가_신고번호        VARCHAR2(20)   */
    private String reqObjSe; /* 검사목적_L04             VARCHAR2(6)    */
    private String reqObjSeNm;
    private String sampleInfoSe; /* 시료정보구분L05          VARCHAR2(6)    */
    private String reqSe1; /* 의뢰구분1_L01            VARCHAR2(6)    */
    private String reqSe2; /* 의뢰구분2_L02            VARCHAR2(6)    */
    private String reqSe3; /* 의뢰구분3_L03            VARCHAR2(6)    */
    private String reqSe1Nm; /* 의뢰구분1_명    */
    private String reqSe2Nm; /* 의뢰구분2_명    */
    private String reqSe3Nm; /* 의뢰구분3_명    */
    private Integer complainIdx; /* 컴플레인IDX              NUMBER(22)     */
    private String complainNm;
    private Integer tkawyIdx; /* 대외기관IDX              NUMBER(22)     */
    private String tkawyNm; /* 대외기관제목                  */
    private String reReqIdx; /* 재검의뢰번호             VARCHAR2(7)    */
    private String reReqNm;
    private String reportSe; /* 성적서양식구분L06        VARCHAR2(6)    */
    private String reportSeNm;
    private String tprt; /* 온도                     VARCHAR2(10)   */
    private String trsptState; /* 운반상태L07              VARCHAR2(6)    */
    private String trsptStateNm;
    private String sampleArivDt; /* 시료도착일자             VARCHAR2(10)   */
    private String deadlineDt; /* 처리기한                 VARCHAR2(10)   */
    private Integer reqFee; /* 수수료_원                NUMBER(22)     */
    private String reqFeeSe; /* 수수료납입종류L08        VARCHAR2(6)    */
    private String reqFeeSeNm;
    private Integer fileId; /* 첨부파일ID               NUMBER(22)     */
    private String reqState; /* 시험진행상태_L09         VARCHAR2(6)    */
    private String reqStateCd; /* 시험진행상태_L09         VARCHAR2(6)    */
    private String rceptDate; /* 접수일                   DATE(7)        */
    private String rceptUserId; /* 접수자ID                 VARCHAR2(20)   */
    private String rceptUserNm; /* 접수자ID                 VARCHAR2(20)   */
    private String reqBrofc; /* 의뢰점   */
    private String reqBrofcNm; /* 의뢰점   */
    private String searchType;
    private String smpDsusSe;
    //추가 1.18
    private String apprReqDt;
    private String reqDtx;
    //추가 2017.02.01 시료번호 min-max
    private String smpNoGrp;
    //추가 2017-02-03 오른쪽 이미지 (돋보기)
    private String prdlstImg;
    private String pBrandMstImg;
    private String wisImg;
    private String mFarmFishImg;
    private String fFarmPlantImg;
    private String envrnt;
    private List<String> reqNoList;
    private String repsItmNm;
    private String smpQy;
    private String smpUnit;
    private String mnfct;   // 제조원
    private String itmCd;
    private String rceptDeptCd;
    private String brofcId; /* 점담당ID                 VARCHAR2(20)   */
    private String brofcNm;
    private Integer apprId; /* 결재ID                   NUMBER(22)     */
    private String reqJdg; /* 의뢰판정L11              CHAR(18)       */
    private String qultId; /* 품직책임자ID             VARCHAR2(20)   */
    private String qultNm;
    private String qultDt; /* 품질책임자확인일시       DATE(7)        */
    private String reqReas; /* 의뢰반려사유             VARCHAR2(200)  */
    private String chngId; /* 최종수정자ID             VARCHAR2(20)   */
    private String chngDate; /* 최종수정일시             DATE(7)        */
    private Integer reqFeePay;/* 납입금액                 Integer        */
    private String refDept1Nm;
    private String refDept2Nm;
    private String skilId; //기술책임자
    //private String labState; //실험배정진행상태L10
    private Integer labCnt;
    private List<ArScrInfoVO> scrInfoLst; /* 연구원정보(품질 책임자,기술책임자) */
    private List<ArLabDeptVO> labLst;  /* 접수부서 */
    private List<ArSmpVO> smpLst;         /* 시료목록 */
    private List<ArItmVO> itmLst;         /* 항목목록 */
    private List<ArSmpVO> smpLablLst;     /* 표시사항 시료목록 */
    private List<ArReqVO> updateGridData;     /* 수수료 목록 */
    private Integer smpCnt;
    private Integer itmCnt;
    private String reqDtStr;
    private String reqDtEnd;
    private String reqVrtlYn;
    private String reqFeeType; // 수수료 입력 타입
    private Integer smpCopyCnt; // 시료복사 갯수
    //결과입력용
    private String smpNo; //시료번호
    private String rstCnfmYn; //결과확인
    private String labDeptCd;
    //분석입력 반려용
    private String cmtSe;
    //결과승인
    private Integer apprSeq;
    private Integer apprNo;
    private String apprDegree;
    private String prosState;
    private String apprDtlCount;
    private String testItmNmLst;

    public String getReqNo() {
        return reqNo;
    }

    public void setReqNo(String reqNo) {
        this.reqNo = reqNo;
    }

    public String getReqTitle() {
        return reqTitle;
    }

    public void setReqTitle(String reqTitle) {
        this.reqTitle = reqTitle;
    }

    public String getReqUserId() {
        return reqUserId;
    }

    public void setReqUserId(String reqUserId) {
        this.reqUserId = reqUserId;
    }

    public String getReqUserNm() {
        return reqUserNm;
    }

    public void setReqUserNm(String reqUserNm) {
        this.reqUserNm = reqUserNm;
    }

    public String getRefUser1Id() {
        return refUser1Id;
    }

    public void setRefUser1Id(String refUser1Id) {
        this.refUser1Id = refUser1Id;
    }

    public String getRefUser2Id() {
        return refUser2Id;
    }

    public void setRefUser2Id(String refUser2Id) {
        this.refUser2Id = refUser2Id;
    }

    public String getRefUser1Nm() {
        return refUser1Nm;
    }

    public void setRefUser1Nm(String refUser1Nm) {
        this.refUser1Nm = refUser1Nm;
    }

    public String getRefUser2Nm() {
        return refUser2Nm;
    }

    public void setRefUser2Nm(String refUser2Nm) {
        this.refUser2Nm = refUser2Nm;
    }

    public String getSpclCmt() {
        return spclCmt;
    }

    public void setSpclCmt(String spclCmt) {
        this.spclCmt = spclCmt;
    }

    public String getReqDeptCd() {
        return reqDeptCd;
    }

    public void setReqDeptCd(String reqDeptCd) {
        this.reqDeptCd = reqDeptCd;
    }

    public String getReqDeptNm() {
        return reqDeptNm;
    }

    public void setReqDeptNm(String reqDeptNm) {
        this.reqDeptNm = reqDeptNm;
    }

    public String getReqDt() {
        return reqDt;
    }

    public void setReqDt(String reqDt) {
        this.reqDt = reqDt;
    }

    public String getRefDept1Cd() {
        return refDept1Cd;
    }

    public void setRefDept1Cd(String refDept1Cd) {
        this.refDept1Cd = refDept1Cd;
    }

    public String getRefDept2Cd() {
        return refDept2Cd;
    }

    public void setRefDept2Cd(String refDept2Cd) {
        this.refDept2Cd = refDept2Cd;
    }

    public String getEntpNm() {
        return entpNm;
    }

    public void setEntpNm(String entpNm) {
        this.entpNm = entpNm;
    }

    public String getEntpChrg() {
        return entpChrg;
    }

    public void setEntpChrg(String entpChrg) {
        this.entpChrg = entpChrg;
    }

    public String getEntpChrgTel() {
        return entpChrgTel;
    }

    public void setEntpChrgTel(String entpChrgTel) {
        this.entpChrgTel = entpChrgTel;
    }

    public String getEntpAddr() {
        return entpAddr;
    }

    public void setEntpAddr(String entpAddr) {
        this.entpAddr = entpAddr;
    }

    public String getEntpCeo() {
        return entpCeo;
    }

    public void setEntpCeo(String entpCeo) {
        this.entpCeo = entpCeo;
    }

    public String getEntpTel() {
        return entpTel;
    }

    public void setEntpTel(String entpTel) {
        this.entpTel = entpTel;
    }

    public String getEntpFax() {
        return entpFax;
    }

    public void setEntpFax(String entpFax) {
        this.entpFax = entpFax;
    }

    public String getEntpRegNo() {
        return entpRegNo;
    }

    public void setEntpRegNo(String entpRegNo) {
        this.entpRegNo = entpRegNo;
    }

    public String getReqObjSe() {
        return reqObjSe;
    }

    public void setReqObjSe(String reqObjSe) {
        this.reqObjSe = reqObjSe;
    }

    public String getReqObjSeNm() {
        return reqObjSeNm;
    }

    public void setReqObjSeNm(String reqObjSeNm) {
        this.reqObjSeNm = reqObjSeNm;
    }

    public String getSampleInfoSe() {
        return sampleInfoSe;
    }

    public void setSampleInfoSe(String sampleInfoSe) {
        this.sampleInfoSe = sampleInfoSe;
    }

    public String getReqSe1() {
        return reqSe1;
    }

    public void setReqSe1(String reqSe1) {
        this.reqSe1 = reqSe1;
    }

    public String getReqSe2() {
        return reqSe2;
    }

    public void setReqSe2(String reqSe2) {
        this.reqSe2 = reqSe2;
    }

    public String getReqSe3() {
        return reqSe3;
    }

    public void setReqSe3(String reqSe3) {
        this.reqSe3 = reqSe3;
    }

    public String getReqSe1Nm() {
        return reqSe1Nm;
    }

    public void setReqSe1Nm(String reqSe1Nm) {
        this.reqSe1Nm = reqSe1Nm;
    }

    public String getReqSe2Nm() {
        return reqSe2Nm;
    }

    public void setReqSe2Nm(String reqSe2Nm) {
        this.reqSe2Nm = reqSe2Nm;
    }

    public String getReqSe3Nm() {
        return reqSe3Nm;
    }

    public void setReqSe3Nm(String reqSe3Nm) {
        this.reqSe3Nm = reqSe3Nm;
    }

    public Integer getComplainIdx() {
        return complainIdx;
    }

    public void setComplainIdx(Integer complainIdx) {
        this.complainIdx = complainIdx;
    }

    public String getComplainNm() {
        return complainNm;
    }

    public void setComplainNm(String complainNm) {
        this.complainNm = complainNm;
    }

    public Integer getTkawyIdx() {
        return tkawyIdx;
    }

    public void setTkawyIdx(Integer tkawyIdx) {
        this.tkawyIdx = tkawyIdx;
    }

    public String getTkawyNm() {
        return tkawyNm;
    }

    public void setTkawyNm(String tkawyNm) {
        this.tkawyNm = tkawyNm;
    }

    public String getReReqIdx() {
        return reReqIdx;
    }

    public void setReReqIdx(String reReqIdx) {
        this.reReqIdx = reReqIdx;
    }

    public String getReReqNm() {
        return reReqNm;
    }

    public void setReReqNm(String reReqNm) {
        this.reReqNm = reReqNm;
    }

    public String getReportSe() {
        return reportSe;
    }

    public void setReportSe(String reportSe) {
        this.reportSe = reportSe;
    }

    public String getReportSeNm() {
        return reportSeNm;
    }

    public void setReportSeNm(String reportSeNm) {
        this.reportSeNm = reportSeNm;
    }

    public String getTprt() {
        return tprt;
    }

    public void setTprt(String tprt) {
        this.tprt = tprt;
    }

    public String getTrsptState() {
        return trsptState;
    }

    public void setTrsptState(String trsptState) {
        this.trsptState = trsptState;
    }

    public String getTrsptStateNm() {
        return trsptStateNm;
    }

    public void setTrsptStateNm(String trsptStateNm) {
        this.trsptStateNm = trsptStateNm;
    }

    public String getSampleArivDt() {
        return sampleArivDt;
    }

    public void setSampleArivDt(String sampleArivDt) {
        this.sampleArivDt = sampleArivDt;
    }

    public String getDeadlineDt() {
        return deadlineDt;
    }

    public void setDeadlineDt(String deadlineDt) {
        this.deadlineDt = deadlineDt;
    }

    public Integer getReqFee() {
        return reqFee;
    }

    public void setReqFee(Integer reqFee) {
        this.reqFee = reqFee;
    }

    public String getReqFeeSe() {
        return reqFeeSe;
    }

    public void setReqFeeSe(String reqFeeSe) {
        this.reqFeeSe = reqFeeSe;
    }

    public String getReqFeeSeNm() {
        return reqFeeSeNm;
    }

    public void setReqFeeSeNm(String reqFeeSeNm) {
        this.reqFeeSeNm = reqFeeSeNm;
    }

    public Integer getFileId() {
        return fileId;
    }

    public void setFileId(Integer fileId) {
        this.fileId = fileId;
    }

    public String getReqState() {
        return reqState;
    }

    public void setReqState(String reqState) {
        this.reqState = reqState;
    }

    public String getReqStateCd() {
        return reqStateCd;
    }

    public void setReqStateCd(String reqStateCd) {
        this.reqStateCd = reqStateCd;
    }

    public String getRceptDate() {
        return rceptDate;
    }

    public void setRceptDate(String rceptDate) {
        this.rceptDate = rceptDate;
    }

    public String getRceptUserId() {
        return rceptUserId;
    }

    public void setRceptUserId(String rceptUserId) {
        this.rceptUserId = rceptUserId;
    }

    public String getRceptUserNm() {
        return rceptUserNm;
    }

    public void setRceptUserNm(String rceptUserNm) {
        this.rceptUserNm = rceptUserNm;
    }

    public String getReqBrofc() {
        return reqBrofc;
    }

    public void setReqBrofc(String reqBrofc) {
        this.reqBrofc = reqBrofc;
    }

    public String getReqBrofcNm() {
        return reqBrofcNm;
    }

    public void setReqBrofcNm(String reqBrofcNm) {
        this.reqBrofcNm = reqBrofcNm;
    }

    public String getSearchType() {
        return searchType;
    }

    public void setSearchType(String searchType) {
        this.searchType = searchType;
    }

    public String getSmpDsusSe() {
        return smpDsusSe;
    }

    public void setSmpDsusSe(String smpDsusSe) {
        this.smpDsusSe = smpDsusSe;
    }

    public String getApprReqDt() {
        return apprReqDt;
    }

    public void setApprReqDt(String apprReqDt) {
        this.apprReqDt = apprReqDt;
    }

    public String getReqDtx() {
        return reqDtx;
    }

    public void setReqDtx(String reqDtx) {
        this.reqDtx = reqDtx;
    }

    public String getSmpNoGrp() {
        return smpNoGrp;
    }

    public void setSmpNoGrp(String smpNoGrp) {
        this.smpNoGrp = smpNoGrp;
    }

    public String getPrdlstImg() {
        return prdlstImg;
    }

    public void setPrdlstImg(String prdlstImg) {
        this.prdlstImg = prdlstImg;
    }

    public String getpBrandMstImg() {
        return pBrandMstImg;
    }

    public void setpBrandMstImg(String pBrandMstImg) {
        this.pBrandMstImg = pBrandMstImg;
    }

    public String getWisImg() {
        return wisImg;
    }

    public void setWisImg(String wisImg) {
        this.wisImg = wisImg;
    }

    public String getmFarmFishImg() {
        return mFarmFishImg;
    }

    public void setmFarmFishImg(String mFarmFishImg) {
        this.mFarmFishImg = mFarmFishImg;
    }

    public String getfFarmPlantImg() {
        return fFarmPlantImg;
    }

    public void setfFarmPlantImg(String fFarmPlantImg) {
        this.fFarmPlantImg = fFarmPlantImg;
    }

    public String getEnvrnt() {
        return envrnt;
    }

    public void setEnvrnt(String envrnt) {
        this.envrnt = envrnt;
    }

    public List<String> getReqNoList() {
        return reqNoList;
    }

    public void setReqNoList(List<String> reqNoList) {
        this.reqNoList = reqNoList;
    }

    public String getRepsItmNm() {
        return repsItmNm;
    }

    public void setRepsItmNm(String repsItmNm) {
        this.repsItmNm = repsItmNm;
    }

    public String getSmpQy() {
        return smpQy;
    }

    public void setSmpQy(String smpQy) {
        this.smpQy = smpQy;
    }

    public String getSmpUnit() {
        return smpUnit;
    }

    public void setSmpUnit(String smpUnit) {
        this.smpUnit = smpUnit;
    }

    public String getMnfct() {
        return mnfct;
    }

    public void setMnfct(String mnfct) {
        this.mnfct = mnfct;
    }

    public String getItmCd() {
        return itmCd;
    }

    public void setItmCd(String itmCd) {
        this.itmCd = itmCd;
    }

    public String getRceptDeptCd() {
        return rceptDeptCd;
    }

    public void setRceptDeptCd(String rceptDeptCd) {
        this.rceptDeptCd = rceptDeptCd;
    }

    public String getBrofcId() {
        return brofcId;
    }

    public void setBrofcId(String brofcId) {
        this.brofcId = brofcId;
    }

    public String getBrofcNm() {
        return brofcNm;
    }

    public void setBrofcNm(String brofcNm) {
        this.brofcNm = brofcNm;
    }

    public Integer getApprId() {
        return apprId;
    }

    public void setApprId(Integer apprId) {
        this.apprId = apprId;
    }

    public String getReqJdg() {
        return reqJdg;
    }

    public void setReqJdg(String reqJdg) {
        this.reqJdg = reqJdg;
    }

    public String getQultId() {
        return qultId;
    }

    public void setQultId(String qultId) {
        this.qultId = qultId;
    }

    public String getQultNm() {
        return qultNm;
    }

    public void setQultNm(String qultNm) {
        this.qultNm = qultNm;
    }

    public String getQultDt() {
        return qultDt;
    }

    public void setQultDt(String qultDt) {
        this.qultDt = qultDt;
    }

    public String getReqReas() {
        return reqReas;
    }

    public void setReqReas(String reqReas) {
        this.reqReas = reqReas;
    }

    public String getChngId() {
        return chngId;
    }

    public void setChngId(String chngId) {
        this.chngId = chngId;
    }

    public String getChngDate() {
        return chngDate;
    }

    public void setChngDate(String chngDate) {
        this.chngDate = chngDate;
    }

    public Integer getReqFeePay() {
        return reqFeePay;
    }

    public void setReqFeePay(Integer reqFeePay) {
        this.reqFeePay = reqFeePay;
    }

    public String getRefDept1Nm() {
        return refDept1Nm;
    }

    public void setRefDept1Nm(String refDept1Nm) {
        this.refDept1Nm = refDept1Nm;
    }

    public String getRefDept2Nm() {
        return refDept2Nm;
    }

    public void setRefDept2Nm(String refDept2Nm) {
        this.refDept2Nm = refDept2Nm;
    }

    public String getSkilId() {
        return skilId;
    }

    public void setSkilId(String skilId) {
        this.skilId = skilId;
    }

    public Integer getLabCnt() {
        return labCnt;
    }

    public void setLabCnt(Integer labCnt) {
        this.labCnt = labCnt;
    }

    public List<ArScrInfoVO> getScrInfoLst() {
        return scrInfoLst;
    }

    public void setScrInfoLst(List<ArScrInfoVO> scrInfoLst) {
        this.scrInfoLst = scrInfoLst;
    }

    public List<ArLabDeptVO> getLabLst() {
        return labLst;
    }

    public void setLabLst(List<ArLabDeptVO> labLst) {
        this.labLst = labLst;
    }

    public List<ArSmpVO> getSmpLst() {
        return smpLst;
    }

    public void setSmpLst(List<ArSmpVO> smpLst) {
        this.smpLst = smpLst;
    }

    public List<ArItmVO> getItmLst() {
        return itmLst;
    }

    public void setItmLst(List<ArItmVO> itmLst) {
        this.itmLst = itmLst;
    }

    public List<ArSmpVO> getSmpLablLst() {
        return smpLablLst;
    }

    public void setSmpLablLst(List<ArSmpVO> smpLablLst) {
        this.smpLablLst = smpLablLst;
    }

    public List<ArReqVO> getUpdateGridData() {
        return updateGridData;
    }

    public void setUpdateGridData(List<ArReqVO> updateGridData) {
        this.updateGridData = updateGridData;
    }

    public Integer getSmpCnt() {
        return smpCnt;
    }

    public void setSmpCnt(Integer smpCnt) {
        this.smpCnt = smpCnt;
    }

    public Integer getItmCnt() {
        return itmCnt;
    }

    public void setItmCnt(Integer itmCnt) {
        this.itmCnt = itmCnt;
    }

    public String getReqDtStr() {
        return reqDtStr;
    }

    public void setReqDtStr(String reqDtStr) {
        this.reqDtStr = reqDtStr;
    }

    public String getReqDtEnd() {
        return reqDtEnd;
    }

    public void setReqDtEnd(String reqDtEnd) {
        this.reqDtEnd = reqDtEnd;
    }

    public String getReqVrtlYn() {
        return reqVrtlYn;
    }

    public void setReqVrtlYn(String reqVrtlYn) {
        this.reqVrtlYn = reqVrtlYn;
    }

    public String getReqFeeType() {
        return reqFeeType;
    }

    public void setReqFeeType(String reqFeeType) {
        this.reqFeeType = reqFeeType;
    }

    public Integer getSmpCopyCnt() {
        return smpCopyCnt;
    }

    public void setSmpCopyCnt(Integer smpCopyCnt) {
        this.smpCopyCnt = smpCopyCnt;
    }

    public String getSmpNo() {
        return smpNo;
    }

    public void setSmpNo(String smpNo) {
        this.smpNo = smpNo;
    }

    public String getRstCnfmYn() {
        return rstCnfmYn;
    }

    public void setRstCnfmYn(String rstCnfmYn) {
        this.rstCnfmYn = rstCnfmYn;
    }

    public String getLabDeptCd() {
        return labDeptCd;
    }

    public void setLabDeptCd(String labDeptCd) {
        this.labDeptCd = labDeptCd;
    }

    public String getCmtSe() {
        return cmtSe;
    }

    public void setCmtSe(String cmtSe) {
        this.cmtSe = cmtSe;
    }

    public Integer getApprSeq() {
        return apprSeq;
    }

    public void setApprSeq(Integer apprSeq) {
        this.apprSeq = apprSeq;
    }

    public Integer getApprNo() {
        return apprNo;
    }

    public void setApprNo(Integer apprNo) {
        this.apprNo = apprNo;
    }

    public String getApprDegree() {
        return apprDegree;
    }

    public void setApprDegree(String apprDegree) {
        this.apprDegree = apprDegree;
    }

    public String getProsState() {
        return prosState;
    }

    public void setProsState(String prosState) {
        this.prosState = prosState;
    }

    public String getApprDtlCount() {
        return apprDtlCount;
    }

    public void setApprDtlCount(String apprDtlCount) {
        this.apprDtlCount = apprDtlCount;
    }

    public String getTestItmNmLst() {
        return testItmNmLst;
    }

    public void setTestItmNmLst(String testItmNmLst) {
        this.testItmNmLst = testItmNmLst;
    }
}