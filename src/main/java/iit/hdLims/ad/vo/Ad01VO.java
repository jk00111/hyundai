package iit.hdLims.ad.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.ArrayList;
import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Ad01VO {
    //시료
    private String isNew;
    private String reqNo;
    private String smpNo;
    private String smpNm;
    private String itmCd;
    private String prdlstCd;
    private String prdlstNm;
    private String itmSeq;
    private String strinNngNo;
    private String brandNm;
    private String mcrn2n;
    private String repsItmNm;
    private String itmNm;

    //분석일지
    private String mcrnDiarIdx;
    private String veriDt;
    private String dsps1Se;
    private String dsps2Se;
    private String cumd1Se;
    private String cumd2Se;
    private String clbh1Se;
    private String clbh2Se;
    private String cultTprt;
    private String spec;
    private String rstVal;
    private String cmplDt;
    private String chngId;
    private String chngDate;
    //분석일지 상세
    private String diarSeq;
    private String analsDt;
    private String posStrin;
    private String negStrin;
    private String pasgCd;
    private String mdumMakeIdx;
    private String fileId;
    private String fileIdDtl;
    private String etc;
    private String mdumCd;
    private String mdumNm;
    private String makeDt;
    private String pasgImg;

    //분석일지
    private List<Ad01SubVO> uptDiarDtlList;
    private List<Ad01SubVO> addDiarDtlList;
    private List<Ad01SubVO> delDiarDtlList;

    private String saveType;
    private String searchType;
    private String mState;
    private String diarFileYn;
    private String fileNm;
    private String jdgFomCd;
    private String choicImpropt;
    private String choicFit;

    // 분석일지 추가정보
    private String addSeq;
    private String addDiv;
    private String rmk;
    private List<Ad01AddInfoVO> insAddInfoList = new ArrayList<Ad01AddInfoVO>();
    private List<Ad01AddInfoVO> updAddInfoList = new ArrayList<Ad01AddInfoVO>();
    private List<Ad01AddInfoVO> delAddInfoList = new ArrayList<Ad01AddInfoVO>();
    private String userId;
    private String labDeptCd;

    public String getIsNew() {
        return isNew;
    }

    public void setIsNew(String isNew) {
        this.isNew = isNew;
    }

    public String getReqNo() {
        return reqNo;
    }

    public void setReqNo(String reqNo) {
        this.reqNo = reqNo;
    }

    public String getSmpNo() {
        return smpNo;
    }

    public void setSmpNo(String smpNo) {
        this.smpNo = smpNo;
    }

    public String getSmpNm() {
        return smpNm;
    }

    public void setSmpNm(String smpNm) {
        this.smpNm = smpNm;
    }

    public String getItmCd() {
        return itmCd;
    }

    public void setItmCd(String itmCd) {
        this.itmCd = itmCd;
    }

    public String getPrdlstCd() {
        return prdlstCd;
    }

    public void setPrdlstCd(String prdlstCd) {
        this.prdlstCd = prdlstCd;
    }

    public String getPrdlstNm() {
        return prdlstNm;
    }

    public void setPrdlstNm(String prdlstNm) {
        this.prdlstNm = prdlstNm;
    }

    public String getItmSeq() {
        return itmSeq;
    }

    public void setItmSeq(String itmSeq) {
        this.itmSeq = itmSeq;
    }

    public String getStrinNngNo() {
        return strinNngNo;
    }

    public void setStrinNngNo(String strinNngNo) {
        this.strinNngNo = strinNngNo;
    }

    public String getBrandNm() {
        return brandNm;
    }

    public void setBrandNm(String brandNm) {
        this.brandNm = brandNm;
    }

    public String getMcrn2n() {
        return mcrn2n;
    }

    public void setMcrn2n(String mcrn2n) {
        this.mcrn2n = mcrn2n;
    }

    public String getRepsItmNm() {
        return repsItmNm;
    }

    public void setRepsItmNm(String repsItmNm) {
        this.repsItmNm = repsItmNm;
    }

    public String getItmNm() {
        return itmNm;
    }

    public void setItmNm(String itmNm) {
        this.itmNm = itmNm;
    }

    public String getMcrnDiarIdx() {
        return mcrnDiarIdx;
    }

    public void setMcrnDiarIdx(String mcrnDiarIdx) {
        this.mcrnDiarIdx = mcrnDiarIdx;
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

    public String getPosStrin() {
        return posStrin;
    }

    public void setPosStrin(String posStrin) {
        this.posStrin = posStrin;
    }

    public String getNegStrin() {
        return negStrin;
    }

    public void setNegStrin(String negStrin) {
        this.negStrin = negStrin;
    }

    public String getPasgCd() {
        return pasgCd;
    }

    public void setPasgCd(String pasgCd) {
        this.pasgCd = pasgCd;
    }

    public String getMdumMakeIdx() {
        return mdumMakeIdx;
    }

    public void setMdumMakeIdx(String mdumMakeIdx) {
        this.mdumMakeIdx = mdumMakeIdx;
    }

    public String getFileId() {
        return fileId;
    }

    public void setFileId(String fileId) {
        this.fileId = fileId;
    }

    public String getFileIdDtl() {
        return fileIdDtl;
    }

    public void setFileIdDtl(String fileIdDtl) {
        this.fileIdDtl = fileIdDtl;
    }

    public String getEtc() {
        return etc;
    }

    public void setEtc(String etc) {
        this.etc = etc;
    }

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

    public String getMakeDt() {
        return makeDt;
    }

    public void setMakeDt(String makeDt) {
        this.makeDt = makeDt;
    }

    public String getPasgImg() {
        return pasgImg;
    }

    public void setPasgImg(String pasgImg) {
        this.pasgImg = pasgImg;
    }

    public List<Ad01SubVO> getUptDiarDtlList() {
        return uptDiarDtlList;
    }

    public void setUptDiarDtlList(List<Ad01SubVO> uptDiarDtlList) {
        this.uptDiarDtlList = uptDiarDtlList;
    }

    public List<Ad01SubVO> getAddDiarDtlList() {
        return addDiarDtlList;
    }

    public void setAddDiarDtlList(List<Ad01SubVO> addDiarDtlList) {
        this.addDiarDtlList = addDiarDtlList;
    }

    public List<Ad01SubVO> getDelDiarDtlList() {
        return delDiarDtlList;
    }

    public void setDelDiarDtlList(List<Ad01SubVO> delDiarDtlList) {
        this.delDiarDtlList = delDiarDtlList;
    }

    public String getSaveType() {
        return saveType;
    }

    public void setSaveType(String saveType) {
        this.saveType = saveType;
    }

    public String getSearchType() {
        return searchType;
    }

    public void setSearchType(String searchType) {
        this.searchType = searchType;
    }

    public String getmState() {
        return mState;
    }

    public void setmState(String mState) {
        this.mState = mState;
    }

    public String getDiarFileYn() {
        return diarFileYn;
    }

    public void setDiarFileYn(String diarFileYn) {
        this.diarFileYn = diarFileYn;
    }

    public String getFileNm() {
        return fileNm;
    }

    public void setFileNm(String fileNm) {
        this.fileNm = fileNm;
    }

    public String getJdgFomCd() {
        return jdgFomCd;
    }

    public void setJdgFomCd(String jdgFomCd) {
        this.jdgFomCd = jdgFomCd;
    }

    public String getChoicImpropt() {
        return choicImpropt;
    }

    public void setChoicImpropt(String choicImpropt) {
        this.choicImpropt = choicImpropt;
    }

    public String getChoicFit() {
        return choicFit;
    }

    public void setChoicFit(String choicFit) {
        this.choicFit = choicFit;
    }

    public String getAddSeq() {
        return addSeq;
    }

    public void setAddSeq(String addSeq) {
        this.addSeq = addSeq;
    }

    public String getAddDiv() {
        return addDiv;
    }

    public void setAddDiv(String addDiv) {
        this.addDiv = addDiv;
    }

    public String getRmk() {
        return rmk;
    }

    public void setRmk(String rmk) {
        this.rmk = rmk;
    }

    public List<Ad01AddInfoVO> getInsAddInfoList() {
        return insAddInfoList;
    }

    public void setInsAddInfoList(List<Ad01AddInfoVO> insAddInfoList) {
        this.insAddInfoList = insAddInfoList;
    }

    public List<Ad01AddInfoVO> getUpdAddInfoList() {
        return updAddInfoList;
    }

    public void setUpdAddInfoList(List<Ad01AddInfoVO> updAddInfoList) {
        this.updAddInfoList = updAddInfoList;
    }

    public List<Ad01AddInfoVO> getDelAddInfoList() {
        return delAddInfoList;
    }

    public void setDelAddInfoList(List<Ad01AddInfoVO> delAddInfoList) {
        this.delAddInfoList = delAddInfoList;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getLabDeptCd() {
        return labDeptCd;
    }

    public void setLabDeptCd(String labDeptCd) {
        this.labDeptCd = labDeptCd;
    }
}
