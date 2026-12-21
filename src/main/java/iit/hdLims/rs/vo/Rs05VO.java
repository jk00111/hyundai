package iit.hdLims.rs.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Rs05VO {
    //rs배지
    private String mdumCd;
    private String mdumNm;
    private String mdumBrandNm;
    private String delYn;
    private String useYn;
    private String chngId;
    private String chngNm;
    private String chngDate;
    //rs배지 제조
    private String mdumMakeIdx;
    private String makeDt;
    private String makeQy;
    private String makeId;
    private String makeNm;
    private String cstdMthSe;
    private String makeLotNo;
    private String lotNo;
    private String etc;
    private String mdumDiarIdx;
    //배지분석일지
    private String pasgCd;
    private String subject;
    private String veriDt;
    private String dsps1Se;
    private String dsps2Se;
    private String cumd1Se;
    private String cumd2Se;
    private String clbh1Se;
    private String clbh2Se;
    private String cultTprt;
    private String negStrin;
    private String spec;
    private String rstVal;
    private String cmplDt;
    private String fileId;
    //배지분석일지 상세
    private String diarSeq;
    private String analsDt;
    //기술책임자
    private String skilId;
    private String skil2Id;
    private String skilNm;
    private String skilCnfmDate;
    private String skil2CnfmDate;
    private String saveType;
    private String userId;
    private String makeDt1;
    private String makeDt2;
    //rowIndex, rs배지 제조
    private String rowIndex;
    //승인여부
    private String state;
    //승인요청일...? - 분석일지결재
    private String chngDate1;
    private String chngDate2;
    //대결자
    private String substId;
    private String subst2Id;
    private String substNm;
    //표준균주 기본정보
    private String strinMstCd;
    private String pcouCd;
    private String strinNm;
    private String strinAbrv;
    private String strinNngNo;
    private String cultCnterSe;
    private String cultCnterNm;
    private String strinDiarIdx;
    private String cultDt;
    private String diarType;
    private String stdCd;
    private String workCd;
    //팝업창 이미지
    private String mdumImg;
    //배지분석일지 상세
    private List<Rs05SubVO> addDiarDtlList;
    private List<Rs05SubVO> uptDiarDtlList;
    private List<Rs05SubVO> delDiarDtlList;

    public String getMdumCd() {
        return mdumCd;
    }

    public void setMdumCd(String mdumCd) {
        this.mdumCd = mdumCd;
    }

    public String getMdumNm() {
        return mdumNm;
    }

    public void setMdumNm(String mdumNm) {
        this.mdumNm = mdumNm;
    }

    public String getMdumBrandNm() {
        return mdumBrandNm;
    }

    public void setMdumBrandNm(String mdumBrandNm) {
        this.mdumBrandNm = mdumBrandNm;
    }

    public String getDelYn() {
        return delYn;
    }

    public void setDelYn(String delYn) {
        this.delYn = delYn;
    }

    public String getUseYn() {
        return useYn;
    }

    public void setUseYn(String useYn) {
        this.useYn = useYn;
    }

    public String getChngId() {
        return chngId;
    }

    public void setChngId(String chngId) {
        this.chngId = chngId;
    }

    public String getChngNm() {
        return chngNm;
    }

    public void setChngNm(String chngNm) {
        this.chngNm = chngNm;
    }

    public String getChngDate() {
        return chngDate;
    }

    public void setChngDate(String chngDate) {
        this.chngDate = chngDate;
    }

    public String getMdumMakeIdx() {
        return mdumMakeIdx;
    }

    public void setMdumMakeIdx(String mdumMakeIdx) {
        this.mdumMakeIdx = mdumMakeIdx;
    }

    public String getMakeDt() {
        return makeDt;
    }

    public void setMakeDt(String makeDt) {
        this.makeDt = makeDt;
    }

    public String getMakeQy() {
        return makeQy;
    }

    public void setMakeQy(String makeQy) {
        this.makeQy = makeQy;
    }

    public String getMakeId() {
        return makeId;
    }

    public void setMakeId(String makeId) {
        this.makeId = makeId;
    }

    public String getMakeNm() {
        return makeNm;
    }

    public void setMakeNm(String makeNm) {
        this.makeNm = makeNm;
    }

    public String getCstdMthSe() {
        return cstdMthSe;
    }

    public void setCstdMthSe(String cstdMthSe) {
        this.cstdMthSe = cstdMthSe;
    }

    public String getMakeLotNo() {
        return makeLotNo;
    }

    public void setMakeLotNo(String makeLotNo) {
        this.makeLotNo = makeLotNo;
    }

    public String getLotNo() {
        return lotNo;
    }

    public void setLotNo(String lotNo) {
        this.lotNo = lotNo;
    }

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

    public String getMdumDiarIdx() {
        return mdumDiarIdx;
    }

    public void setMdumDiarIdx(String mdumDiarIdx) {
        this.mdumDiarIdx = mdumDiarIdx;
    }

    public String getPasgCd() {
        return pasgCd;
    }

    public void setPasgCd(String pasgCd) {
        this.pasgCd = pasgCd;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getVeriDt() {
        return veriDt;
    }

    public void setVeriDt(String veriDt) {
        this.veriDt = veriDt;
    }

    public String getDsps1Se() {
        return dsps1Se;
    }

    public void setDsps1Se(String dsps1Se) {
        this.dsps1Se = dsps1Se;
    }

    public String getDsps2Se() {
        return dsps2Se;
    }

    public void setDsps2Se(String dsps2Se) {
        this.dsps2Se = dsps2Se;
    }

    public String getCumd1Se() {
        return cumd1Se;
    }

    public void setCumd1Se(String cumd1Se) {
        this.cumd1Se = cumd1Se;
    }

    public String getCumd2Se() {
        return cumd2Se;
    }

    public void setCumd2Se(String cumd2Se) {
        this.cumd2Se = cumd2Se;
    }

    public String getClbh1Se() {
        return clbh1Se;
    }

    public void setClbh1Se(String clbh1Se) {
        this.clbh1Se = clbh1Se;
    }

    public String getClbh2Se() {
        return clbh2Se;
    }

    public void setClbh2Se(String clbh2Se) {
        this.clbh2Se = clbh2Se;
    }

    public String getCultTprt() {
        return cultTprt;
    }

    public void setCultTprt(String cultTprt) {
        this.cultTprt = cultTprt;
    }

    public String getNegStrin() {
        return negStrin;
    }

    public void setNegStrin(String negStrin) {
        this.negStrin = negStrin;
    }

    public String getSpec() {
        return spec;
    }

    public void setSpec(String spec) {
        this.spec = spec;
    }

    public String getRstVal() {
        return rstVal;
    }

    public void setRstVal(String rstVal) {
        this.rstVal = rstVal;
    }

    public String getCmplDt() {
        return cmplDt;
    }

    public void setCmplDt(String cmplDt) {
        this.cmplDt = cmplDt;
    }

    public String getFileId() {
        return fileId;
    }

    public void setFileId(String fileId) {
        this.fileId = fileId;
    }

    public String getDiarSeq() {
        return diarSeq;
    }

    public void setDiarSeq(String diarSeq) {
        this.diarSeq = diarSeq;
    }

    public String getAnalsDt() {
        return analsDt;
    }

    public void setAnalsDt(String analsDt) {
        this.analsDt = analsDt;
    }

    public String getSkilId() {
        return skilId;
    }

    public void setSkilId(String skilId) {
        this.skilId = skilId;
    }

    public String getSkil2Id() {
        return skil2Id;
    }

    public void setSkil2Id(String skil2Id) {
        this.skil2Id = skil2Id;
    }

    public String getSkilNm() {
        return skilNm;
    }

    public void setSkilNm(String skilNm) {
        this.skilNm = skilNm;
    }

    public String getSkilCnfmDate() {
        return skilCnfmDate;
    }

    public void setSkilCnfmDate(String skilCnfmDate) {
        this.skilCnfmDate = skilCnfmDate;
    }

    public String getSaveType() {
        return saveType;
    }

    public void setSaveType(String saveType) {
        this.saveType = saveType;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getMakeDt1() {
        return makeDt1;
    }

    public void setMakeDt1(String makeDt1) {
        this.makeDt1 = makeDt1;
    }

    public String getMakeDt2() {
        return makeDt2;
    }

    public void setMakeDt2(String makeDt2) {
        this.makeDt2 = makeDt2;
    }

    public String getRowIndex() {
        return rowIndex;
    }

    public void setRowIndex(String rowIndex) {
        this.rowIndex = rowIndex;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getChngDate1() {
        return chngDate1;
    }

    public void setChngDate1(String chngDate1) {
        this.chngDate1 = chngDate1;
    }

    public String getChngDate2() {
        return chngDate2;
    }

    public void setChngDate2(String chngDate2) {
        this.chngDate2 = chngDate2;
    }

    public String getSubstId() {
        return substId;
    }

    public void setSubstId(String substId) {
        this.substId = substId;
    }

    public String getSubstNm() {
        return substNm;
    }

    public void setSubstNm(String substNm) {
        this.substNm = substNm;
    }

    public String getStrinMstCd() {
        return strinMstCd;
    }

    public void setStrinMstCd(String strinMstCd) {
        this.strinMstCd = strinMstCd;
    }

    public String getPcouCd() {
        return pcouCd;
    }

    public void setPcouCd(String pcouCd) {
        this.pcouCd = pcouCd;
    }

    public String getStrinNm() {
        return strinNm;
    }

    public void setStrinNm(String strinNm) {
        this.strinNm = strinNm;
    }

    public String getStrinAbrv() {
        return strinAbrv;
    }

    public void setStrinAbrv(String strinAbrv) {
        this.strinAbrv = strinAbrv;
    }

    public String getStrinNngNo() {
        return strinNngNo;
    }

    public void setStrinNngNo(String strinNngNo) {
        this.strinNngNo = strinNngNo;
    }

    public String getCultCnterSe() {
        return cultCnterSe;
    }

    public void setCultCnterSe(String cultCnterSe) {
        this.cultCnterSe = cultCnterSe;
    }

    public String getCultCnterNm() {
        return cultCnterNm;
    }

    public void setCultCnterNm(String cultCnterNm) {
        this.cultCnterNm = cultCnterNm;
    }

    public String getStrinDiarIdx() {
        return strinDiarIdx;
    }

    public void setStrinDiarIdx(String strinDiarIdx) {
        this.strinDiarIdx = strinDiarIdx;
    }

    public String getCultDt() {
        return cultDt;
    }

    public void setCultDt(String cultDt) {
        this.cultDt = cultDt;
    }

    public String getDiarType() {
        return diarType;
    }

    public void setDiarType(String diarType) {
        this.diarType = diarType;
    }

    public String getStdCd() {
        return stdCd;
    }

    public void setStdCd(String stdCd) {
        this.stdCd = stdCd;
    }

    public String getWorkCd() {
        return workCd;
    }

    public void setWorkCd(String workCd) {
        this.workCd = workCd;
    }

    public String getMdumImg() {
        return mdumImg;
    }

    public void setMdumImg(String mdumImg) {
        this.mdumImg = mdumImg;
    }

    public List<Rs05SubVO> getAddDiarDtlList() {
        return addDiarDtlList;
    }

    public void setAddDiarDtlList(List<Rs05SubVO> addDiarDtlList) {
        this.addDiarDtlList = addDiarDtlList;
    }

    public List<Rs05SubVO> getUptDiarDtlList() {
        return uptDiarDtlList;
    }

    public void setUptDiarDtlList(List<Rs05SubVO> uptDiarDtlList) {
        this.uptDiarDtlList = uptDiarDtlList;
    }

    public List<Rs05SubVO> getDelDiarDtlList() {
        return delDiarDtlList;
    }

    public void setDelDiarDtlList(List<Rs05SubVO> delDiarDtlList) {
        this.delDiarDtlList = delDiarDtlList;
    }
}
