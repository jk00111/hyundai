package iit.hdLims.im.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class Im01VO extends CommonVO {
    private String intmIdx           ;
    private String intmMngNo           ;
    /**
	 * @return the intmBuyDtCk
	 */
	public String getIntmBuyDtCk() {
		return intmBuyDtCk;
	}
	/**
	 * @param intmBuyDtCk the intmBuyDtCk to set
	 */
	public void setIntmBuyDtCk(String intmBuyDtCk) {
		this.intmBuyDtCk = intmBuyDtCk;
	}
	private String seInstYnChk;
	private String seKolasYnChk;
	/**
	 * @return the seInstYnChk
	 */
	public String getSeInstYnChk() {
		return seInstYnChk;
	}
	/**
	 * @param seInstYnChk the seInstYnChk to set
	 */
	public void setSeInstYnChk(String seInstYnChk) {
		this.seInstYnChk = seInstYnChk;
	}
	/**
	 * @return the seKolasYnChk
	 */
	public String getSeKolasYnChk() {
		return seKolasYnChk;
	}
	/**
	 * @param seKolasYnChk the seKolasYnChk to set
	 */
	public void setSeKolasYnChk(String seKolasYnChk) {
		this.seKolasYnChk = seKolasYnChk;
	}
	/**
	 * @return the seEtcYnChk
	 */
	public String getSeEtcYnChk() {
		return seEtcYnChk;
	}
	/**
	 * @param seEtcYnChk the seEtcYnChk to set
	 */
	public void setSeEtcYnChk(String seEtcYnChk) {
		this.seEtcYnChk = seEtcYnChk;
	}
	private String seEtcYnChk;
	private String intmBuyDt ;
    private String intmBuyDtCk ;
    private String intmImgMask           ;
    private String intmImgOrgMask           ;
    private String seInstYn           ;
    private String seKolasYn           ;
    private String seEtcYn           ;
    private String pofrYn           ;
    private String useYn           ;
    private String testUseYn           ;
    private String prvdEntpNm ;
    private String prvdEntpTel ;
    private String buyPrice ;
    private String realm ;
    private String mngChrgId ;
    private String etc ;
    private String chngId ;
    private String chngDate ;
    private String chckSeq;
    private String chckDt ;
    private String chckNextDt ;
    private String skilId ;
    private String skilCnfmDate ;
    private String fileId ;
    private String rstSeq ;
    private String rst1Se ;
    private String rst2Se ;
    private String chckItem ;
    private String chckMth ;
    private String chckSpec ;
    private String chckRst ;
    private String chckJdg ;
    private String pofrSeq ;
    private String pofrInst ;
    private String pofrDt ;
    private String pofrNextDt ;
    private String repaSeq ;
    private String repaInst ;
    private String repaInstTel ;
    private String repaDt ;
    private String repaEtc ;
    private String intmNm ;
    private String datepicker3 ;
    private String datepicker2 ;
    private String datepicker1 ;
    private String createId ;
    private String datepicker4 ;
    private String state ;
    private String userNm ;
    private String crdateId ;
    private String intmFileId ;
    private String fileSeq ;
    private String limitDt ;

    private List<Im01VO> addGridData 	;
    private List<Im01VO> updateGridData 	;
    private List<Im01VO> delGridData 	;
    private List<Im01VO> addGridData03 	;
    private List<Im01VO> updateGridData03 	;
    private List<Im01VO> delGridData03 	;


	/**
	 * @return the limitDt
	 */
	public String getLimitDt() {
		return limitDt;
	}
	/**
	 * @param limitDt the fileSeq to set
	 */
	public void setLimitDt(String limitDt) {
		this.limitDt = limitDt;
	}

	/**
	 * @return the fileSeq
	 */
	public String getFileSeq() {
		return fileSeq;
	}
	/**
	 * @param fileSeq the fileSeq to set
	 */
	public void setFileSeq(String fileSeq) {
		this.fileSeq = fileSeq;
	}
	/**
	 * @return the intmFileId
	 */
	public String getIntmFileId() {
		return intmFileId;
	}
	/**
	 * @param intmFileId the intmFileId to set
	 */
	public void setIntmFileId(String intmFileId) {
		this.intmFileId = intmFileId;
	}
	/**
	 * @return the crdateId
	 */
	public String getCrdateId() {
		return crdateId;
	}
	/**
	 * @param crdateId the crdateId to set
	 */
	public void setCrdateId(String crdateId) {
		this.crdateId = crdateId;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	/**
	 * @return the addGridData03
	 */
	public List<Im01VO> getAddGridData03() {
		return addGridData03;
	}
	/**
	 * @param addGridData03 the addGridData03 to set
	 */
	public void setAddGridData03(List<Im01VO> addGridData03) {
		this.addGridData03 = addGridData03;
	}
	/**
	 * @return the updateGridData03
	 */
	public List<Im01VO> getUpdateGridData03() {
		return updateGridData03;
	}
	/**
	 * @param updateGridData03 the updateGridData03 to set
	 */
	public void setUpdateGridData03(List<Im01VO> updateGridData03) {
		this.updateGridData03 = updateGridData03;
	}
	/**
	 * @return the delGridData03
	 */
	public List<Im01VO> getDelGridData03() {
		return delGridData03;
	}
	/**
	 * @param delGridData03 the delGridData03 to set
	 */
	public void setDelGridData03(List<Im01VO> delGridData03) {
		this.delGridData03 = delGridData03;
	}
	/**
	 * @return the addGridData
	 */
	public List<Im01VO> getAddGridData() {
		return addGridData;
	}
	/**
	 * @param addGridData the addGridData to set
	 */
	public void setAddGridData(List<Im01VO> addGridData) {
		this.addGridData = addGridData;
	}
	/**
	 * @return the updateGridData
	 */
	public List<Im01VO> getUpdateGridData() {
		return updateGridData;
	}
	/**
	 * @param updateGridData the updateGridData to set
	 */
	public void setUpdateGridData(List<Im01VO> updateGridData) {
		this.updateGridData = updateGridData;
	}
	/**
	 * @return the delGridData
	 */
	public List<Im01VO> getDelGridData() {
		return delGridData;
	}
	/**
	 * @param delGridData the delGridData to set
	 */
	public void setDelGridData(List<Im01VO> delGridData) {
		this.delGridData = delGridData;
	}
	/**
	 * @return the state
	 */
	public String getState() {
		return state;
	}
	/**
	 * @param state the state to set
	 */
	public void setState(String state) {
		this.state = state;
	}
	/**
	 * @return the datepicker4
	 */
	public String getDatepicker4() {
		return datepicker4;
	}
	/**
	 * @param datepicker4 the datepicker4 to set
	 */
	public void setDatepicker4(String datepicker4) {
		this.datepicker4 = datepicker4;
	}
	/**
	 * @return the createId
	 */
	public String getCreateId() {
		return createId;
	}
	/**
	 * @param createId the createId to set
	 */
	public void setCreateId(String createId) {
		this.createId = createId;
	}
	/**
	 * @return the datepicker3
	 */
	public String getDatepicker3() {
		return datepicker3;
	}
	/**
	 * @param datepicker3 the datepicker3 to set
	 */
	public void setDatepicker3(String datepicker3) {
		this.datepicker3 = datepicker3;
	}
	/**
	 * @return the datepicker2
	 */
	public String getDatepicker2() {
		return datepicker2;
	}
	/**
	 * @param datepicker2 the datepicker2 to set
	 */
	public void setDatepicker2(String datepicker2) {
		this.datepicker2 = datepicker2;
	}
	/**
	 * @return the datepicker1
	 */
	public String getDatepicker1() {
		return datepicker1;
	}
	/**
	 * @param datepicker1 the datepicker1 to set
	 */
	public void setDatepicker1(String datepicker1) {
		this.datepicker1 = datepicker1;
	}
	/**
	 * @return the intmNm
	 */
	public String getIntmNm() {
		return intmNm;
	}
	/**
	 * @param intmNm the intmNm to set
	 */
	public void setIntmNm(String intmNm) {
		this.intmNm = intmNm;
	}
	/**
	 * @return the intmIdx
	 */
	public String getIntmIdx() {
		return intmIdx;
	}
	/**
	 * @param intmIdx the intmIdx to set
	 */
	public void setIntmIdx(String intmIdx) {
		this.intmIdx = intmIdx;
	}
	/**
	 * @return the intmMngNo
	 */
	public String getIntmMngNo() {
		return intmMngNo;
	}
	/**
	 * @param intmMngNo the intmMngNo to set
	 */
	public void setIntmMngNo(String intmMngNo) {
		this.intmMngNo = intmMngNo;
	}
	/**
	 * @return the intmBuyDt
	 */
	public String getIntmBuyDt() {
		return intmBuyDt;
	}
	/**
	 * @param intmBuyDt the intmBuyDt to set
	 */
	public void setIntmBuyDt(String intmBuyDt) {
		this.intmBuyDt = intmBuyDt;
	}
	/**
	 * @return the intmImgMask
	 */
	public String getIntmImgMask() {
		return intmImgMask;
	}
	/**
	 * @param intmImgMask the intmImgMask to set
	 */
	public void setIntmImgMask(String intmImgMask) {
		this.intmImgMask = intmImgMask;
	}
	/**
	 * @return the intmImgOrgMask
	 */
	public String getIntmImgOrgMask() {
		return intmImgOrgMask;
	}
	/**
	 * @param intmImgOrgMask the intmImgOrgMask to set
	 */
	public void setIntmImgOrgMask(String intmImgOrgMask) {
		this.intmImgOrgMask = intmImgOrgMask;
	}
	/**
	 * @return the seInstYn
	 */
	public String getSeInstYn() {
		return seInstYn;
	}
	/**
	 * @param seInstYn the seInstYn to set
	 */
	public void setSeInstYn(String seInstYn) {
		this.seInstYn = seInstYn;
	}
	/**
	 * @return the seKolasYn
	 */
	public String getSeKolasYn() {
		return seKolasYn;
	}
	/**
	 * @param seKolasYn the seKolasYn to set
	 */
	public void setSeKolasYn(String seKolasYn) {
		this.seKolasYn = seKolasYn;
	}
	/**
	 * @return the seEtcYn
	 */
	public String getSeEtcYn() {
		return seEtcYn;
	}
	/**
	 * @param seEtcYn the seEtcYn to set
	 */
	public void setSeEtcYn(String seEtcYn) {
		this.seEtcYn = seEtcYn;
	}
	/**
	 * @return the pofrYn
	 */
	public String getPofrYn() {
		return pofrYn;
	}
	/**
	 * @param pofrYn the pofrYn to set
	 */
	public void setPofrYn(String pofrYn) {
		this.pofrYn = pofrYn;
	}
	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}
	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
	/**
	 * @return the testUseYn
	 */
	public String getTestUseYn() {
		return testUseYn;
	}
	/**
	 * @param testUseYn the testUseYn to set
	 */
	public void setTestUseYn(String testUseYn) {
		this.testUseYn = testUseYn;
	}
	/**
	 * @return the prvdEntpNm
	 */
	public String getPrvdEntpNm() {
		return prvdEntpNm;
	}
	/**
	 * @param prvdEntpNm the prvdEntpNm to set
	 */
	public void setPrvdEntpNm(String prvdEntpNm) {
		this.prvdEntpNm = prvdEntpNm;
	}
	/**
	 * @return the prvdEntpTel
	 */
	public String getPrvdEntpTel() {
		return prvdEntpTel;
	}
	/**
	 * @param prvdEntpTel the prvdEntpTel to set
	 */
	public void setPrvdEntpTel(String prvdEntpTel) {
		this.prvdEntpTel = prvdEntpTel;
	}
	/**
	 * @return the buyPrice
	 */
	public String getBuyPrice() {
		return buyPrice;
	}
	/**
	 * @param buyPrice the buyPrice to set
	 */
	public void setBuyPrice(String buyPrice) {
		this.buyPrice = buyPrice;
	}
	/**
	 * @return the realm
	 */
	public String getRealm() {
		return realm;
	}
	/**
	 * @param realm the realm to set
	 */
	public void setRealm(String realm) {
		this.realm = realm;
	}
	/**
	 * @return the mngChrgId
	 */
	public String getMngChrgId() {
		return mngChrgId;
	}
	/**
	 * @param mngChrgId the mngChrgId to set
	 */
	public void setMngChrgId(String mngChrgId) {
		this.mngChrgId = mngChrgId;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}
	/**
	 * @return the chngId
	 */
	public String getChngId() {
		return chngId;
	}
	/**
	 * @param chngId the chngId to set
	 */
	public void setChngId(String chngId) {
		this.chngId = chngId;
	}
	/**
	 * @return the chngDate
	 */
	public String getChngDate() {
		return chngDate;
	}
	/**
	 * @param chngDate the chngDate to set
	 */
	public void setChngDate(String chngDate) {
		this.chngDate = chngDate;
	}
	/**
	 * @return the chckSeq
	 */
	public String getChckSeq() {
		return chckSeq;
	}
	/**
	 * @param chckSeq the chckSeq to set
	 */
	public void setChckSeq(String chckSeq) {
		this.chckSeq = chckSeq;
	}
	/**
	 * @return the chckDt
	 */
	public String getChckDt() {
		return chckDt;
	}
	/**
	 * @param chckDt the chckDt to set
	 */
	public void setChckDt(String chckDt) {
		this.chckDt = chckDt;
	}
	/**
	 * @return the chckNextDt
	 */
	public String getChckNextDt() {
		return chckNextDt;
	}
	/**
	 * @param chckNextDt the chckNextDt to set
	 */
	public void setChckNextDt(String chckNextDt) {
		this.chckNextDt = chckNextDt;
	}
	/**
	 * @return the skilId
	 */
	public String getSkilId() {
		return skilId;
	}
	/**
	 * @param skilId the skilId to set
	 */
	public void setSkilId(String skilId) {
		this.skilId = skilId;
	}
	/**
	 * @return the skilCnfmDate
	 */
	public String getSkilCnfmDate() {
		return skilCnfmDate;
	}
	/**
	 * @param skilCnfmDate the skilCnfmDate to set
	 */
	public void setSkilCnfmDate(String skilCnfmDate) {
		this.skilCnfmDate = skilCnfmDate;
	}
	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the rstSeq
	 */
	public String getRstSeq() {
		return rstSeq;
	}
	/**
	 * @param rstSeq the rstSeq to set
	 */
	public void setRstSeq(String rstSeq) {
		this.rstSeq = rstSeq;
	}
	/**
	 * @return the rst1Se
	 */
	public String getRst1Se() {
		return rst1Se;
	}
	/**
	 * @param rst1Se the rst1Se to set
	 */
	public void setRst1Se(String rst1Se) {
		this.rst1Se = rst1Se;
	}
	/**
	 * @return the rst2Se
	 */
	public String getRst2Se() {
		return rst2Se;
	}
	/**
	 * @param rst2Se the rst2Se to set
	 */
	public void setRst2Se(String rst2Se) {
		this.rst2Se = rst2Se;
	}
	/**
	 * @return the chckItem
	 */
	public String getChckItem() {
		return chckItem;
	}
	/**
	 * @param chckItem the chckItem to set
	 */
	public void setChckItem(String chckItem) {
		this.chckItem = chckItem;
	}
	/**
	 * @return the chckMth
	 */
	public String getChckMth() {
		return chckMth;
	}
	/**
	 * @param chckMth the chckMth to set
	 */
	public void setChckMth(String chckMth) {
		this.chckMth = chckMth;
	}
	/**
	 * @return the chckSpec
	 */
	public String getChckSpec() {
		return chckSpec;
	}
	/**
	 * @param chckSpec the chckSpec to set
	 */
	public void setChckSpec(String chckSpec) {
		this.chckSpec = chckSpec;
	}
	/**
	 * @return the chckRst
	 */
	public String getChckRst() {
		return chckRst;
	}
	/**
	 * @param chckRst the chckRst to set
	 */
	public void setChckRst(String chckRst) {
		this.chckRst = chckRst;
	}
	/**
	 * @return the chckJdg
	 */
	public String getChckJdg() {
		return chckJdg;
	}
	/**
	 * @param chckJdg the chckJdg to set
	 */
	public void setChckJdg(String chckJdg) {
		this.chckJdg = chckJdg;
	}
	/**
	 * @return the pofrSeq
	 */
	public String getPofrSeq() {
		return pofrSeq;
	}
	/**
	 * @param pofrSeq the pofrSeq to set
	 */
	public void setPofrSeq(String pofrSeq) {
		this.pofrSeq = pofrSeq;
	}
	/**
	 * @return the pofrInst
	 */
	public String getPofrInst() {
		return pofrInst;
	}
	/**
	 * @param pofrInst the pofrInst to set
	 */
	public void setPofrInst(String pofrInst) {
		this.pofrInst = pofrInst;
	}
	/**
	 * @return the pofrDt
	 */
	public String getPofrDt() {
		return pofrDt;
	}
	/**
	 * @param pofrDt the pofrDt to set
	 */
	public void setPofrDt(String pofrDt) {
		this.pofrDt = pofrDt;
	}
	/**
	 * @return the pofrNextDt
	 */
	public String getPofrNextDt() {
		return pofrNextDt;
	}
	/**
	 * @param pofrNextDt the pofrNextDt to set
	 */
	public void setPofrNextDt(String pofrNextDt) {
		this.pofrNextDt = pofrNextDt;
	}
	/**
	 * @return the repaSeq
	 */
	public String getRepaSeq() {
		return repaSeq;
	}
	/**
	 * @param repaSeq the repaSeq to set
	 */
	public void setRepaSeq(String repaSeq) {
		this.repaSeq = repaSeq;
	}
	/**
	 * @return the repaInst
	 */
	public String getRepaInst() {
		return repaInst;
	}
	/**
	 * @param repaInst the repaInst to set
	 */
	public void setRepaInst(String repaInst) {
		this.repaInst = repaInst;
	}
	/**
	 * @return the repaInstTel
	 */
	public String getRepaInstTel() {
		return repaInstTel;
	}
	/**
	 * @param repaInstTel the repaInstTel to set
	 */
	public void setRepaInstTel(String repaInstTel) {
		this.repaInstTel = repaInstTel;
	}
	/**
	 * @return the repaDt
	 */
	public String getRepaDt() {
		return repaDt;
	}
	/**
	 * @param repaDt the repaDt to set
	 */
	public void setRepaDt(String repaDt) {
		this.repaDt = repaDt;
	}
	/**
	 * @return the repaEtc
	 */
	public String getRepaEtc() {
		return repaEtc;
	}
	/**
	 * @param repaEtc the repaEtc to set
	 */
	public void setRepaEtc(String repaEtc) {
		this.repaEtc = repaEtc;
	}



}