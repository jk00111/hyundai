package iit.hdLims.rs.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Rs01VO {
    //표준균주분양
	private String cultDt;
    private String strinDiarIdx;
    private String pcouUserId;
    private String cstdMthSe;
    private String cstdMthTprt;
    private String pcouStateSe;
    private String mngSe;
    private String spclCmt;
    private String strinNngNo;
    private String pcouStateText;
    private String strinNo;
    private String cultCnterSe;
    private String chngId;
    private String chngDate;
    private String strinMstCd;
    private String strinNm;
    private String pcouCd;
    //표준균주마스터
    private String strinAbrv;
    private String delYn;
    private String useYn;
    //작업용, 표준용, 계대
    private String stdCd;
    private String workCd;
    private String pasgCd;
    private String strinUseDt;
    private String pasgNo;
    private String code;
    private String diar;

    private String saveType;

    //연구원
    private String userNm;
    private String userId;
    private String rsfcSe;
    private String rsfcNm;
    private String userCd;

    //분석일지
    private String skilNm;
    private String skilId;
    private String skil2Id;
    private String cmplDt;
    private String subject;
    private String veriDt;

    //std, work 저장
    private List<Rs01SubVO> stdSave;
    private List<Rs01SubVO> workSave;
    private List<Rs01SubVO> pasgSave;

    //code
    private String codeName;

    //표준균주 일정 search
    private String searchObjNm;
    private String searchObj;

    public String getCultDt() {
        return cultDt;
    }

    public void setCultDt(String cultDt) {
        this.cultDt = cultDt;
    }

    public String getStrinDiarIdx() {
        return strinDiarIdx;
    }

    public void setStrinDiarIdx(String strinDiarIdx) {
        this.strinDiarIdx = strinDiarIdx;
    }

    public String getPcouUserId() {
        return pcouUserId;
    }

    public void setPcouUserId(String pcouUserId) {
        this.pcouUserId = pcouUserId;
    }

    public String getCstdMthSe() {
        return cstdMthSe;
    }

    public void setCstdMthSe(String cstdMthSe) {
        this.cstdMthSe = cstdMthSe;
    }

    public String getCstdMthTprt() {
        return cstdMthTprt;
    }

    public void setCstdMthTprt(String cstdMthTprt) {
        this.cstdMthTprt = cstdMthTprt;
    }

    public String getPcouStateSe() {
        return pcouStateSe;
    }

    public void setPcouStateSe(String pcouStateSe) {
        this.pcouStateSe = pcouStateSe;
    }

    public String getMngSe() {
        return mngSe;
    }

    public void setMngSe(String mngSe) {
        this.mngSe = mngSe;
    }

    public String getSpclCmt() {
        return spclCmt;
    }

    public void setSpclCmt(String spclCmt) {
        this.spclCmt = spclCmt;
    }

    public String getStrinNngNo() {
        return strinNngNo;
    }

    public void setStrinNngNo(String strinNngNo) {
        this.strinNngNo = strinNngNo;
    }

    public String getPcouStateText() {
        return pcouStateText;
    }

    public void setPcouStateText(String pcouStateText) {
        this.pcouStateText = pcouStateText;
    }

    public String getStrinNo() {
        return strinNo;
    }

    public void setStrinNo(String strinNo) {
        this.strinNo = strinNo;
    }

    public String getCultCnterSe() {
        return cultCnterSe;
    }

    public void setCultCnterSe(String cultCnterSe) {
        this.cultCnterSe = cultCnterSe;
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

    public String getStrinMstCd() {
        return strinMstCd;
    }

    public void setStrinMstCd(String strinMstCd) {
        this.strinMstCd = strinMstCd;
    }

    public String getStrinNm() {
        return strinNm;
    }

    public void setStrinNm(String strinNm) {
        this.strinNm = strinNm;
    }

    public String getPcouCd() {
        return pcouCd;
    }

    public void setPcouCd(String pcouCd) {
        this.pcouCd = pcouCd;
    }

    public String getStrinAbrv() {
        return strinAbrv;
    }

    public void setStrinAbrv(String strinAbrv) {
        this.strinAbrv = strinAbrv;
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

    public String getPasgCd() {
        return pasgCd;
    }

    public void setPasgCd(String pasgCd) {
        this.pasgCd = pasgCd;
    }

    public String getStrinUseDt() {
        return strinUseDt;
    }

    public void setStrinUseDt(String strinUseDt) {
        this.strinUseDt = strinUseDt;
    }

    public String getPasgNo() {
        return pasgNo;
    }

    public void setPasgNo(String pasgNo) {
        this.pasgNo = pasgNo;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getDiar() {
        return diar;
    }

    public void setDiar(String diar) {
        this.diar = diar;
    }

    public String getSaveType() {
        return saveType;
    }

    public void setSaveType(String saveType) {
        this.saveType = saveType;
    }

    public String getUserNm() {
        return userNm;
    }

    public void setUserNm(String userNm) {
        this.userNm = userNm;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getRsfcSe() {
        return rsfcSe;
    }

    public void setRsfcSe(String rsfcSe) {
        this.rsfcSe = rsfcSe;
    }

    public String getRsfcNm() {
        return rsfcNm;
    }

    public void setRsfcNm(String rsfcNm) {
        this.rsfcNm = rsfcNm;
    }

    public String getUserCd() {
        return userCd;
    }

    public void setUserCd(String userCd) {
        this.userCd = userCd;
    }

    public String getSkilNm() {
        return skilNm;
    }

    public void setSkilNm(String skilNm) {
        this.skilNm = skilNm;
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

    public String getCmplDt() {
        return cmplDt;
    }

    public void setCmplDt(String cmplDt) {
        this.cmplDt = cmplDt;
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

    public List<Rs01SubVO> getStdSave() {
        return stdSave;
    }

    public void setStdSave(List<Rs01SubVO> stdSave) {
        this.stdSave = stdSave;
    }

    public List<Rs01SubVO> getWorkSave() {
        return workSave;
    }

    public void setWorkSave(List<Rs01SubVO> workSave) {
        this.workSave = workSave;
    }

    public List<Rs01SubVO> getPasgSave() {
        return pasgSave;
    }

    public void setPasgSave(List<Rs01SubVO> pasgSave) {
        this.pasgSave = pasgSave;
    }

    public String getCodeName() {
        return codeName;
    }

    public void setCodeName(String codeName) {
        this.codeName = codeName;
    }

    public String getSearchObjNm() {
        return searchObjNm;
    }

    public void setSearchObjNm(String searchObjNm) {
        this.searchObjNm = searchObjNm;
    }

    public String getSearchObj() {
        return searchObj;
    }

    public void setSearchObj(String searchObj) {
        this.searchObj = searchObj;
    }
}
