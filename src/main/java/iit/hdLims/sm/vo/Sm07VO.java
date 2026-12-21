package iit.hdLims.sm.vo;

import iit.hdLims.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class Sm07VO extends CommonVO {
    private String entpIdx          ; 
    private String entpNm          ;
    private String entpChrgTel          ;
    private String entpChrg          ;
    private String entpAddr          ;
    private String entpCeo          ;
    private String entpTel          ;
    private String entpRegNo          ;
    private String useYn          ;
    private String entpFax          ;
    private String createId          ;
    private String entp          ;
    
    
	/**
	 * @return the entp
	 */
	public String getEntp() {
		return entp;
	}
	/**
	 * @param entp the entp to set
	 */
	public void setEntp(String entp) {
		this.entp = entp;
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
	 * @return the entpIdx
	 */
	public String getEntpIdx() {
		return entpIdx;
	}
	/**
	 * @param entpIdx the entpIdx to set
	 */
	public void setEntpIdx(String entpIdx) {
		this.entpIdx = entpIdx;
	}
	/**
	 * @return the entpNm
	 */
	public String getEntpNm() {
		return entpNm;
	}
	/**
	 * @param entpNm the entpNm to set
	 */
	public void setEntpNm(String entpNm) {
		this.entpNm = entpNm;
	}
	/**
	 * @return the entpChrgTel
	 */
	public String getEntpChrgTel() {
		return entpChrgTel;
	}
	/**
	 * @param entpChrgTel the entpChrgTel to set
	 */
	public void setEntpChrgTel(String entpChrgTel) {
		this.entpChrgTel = entpChrgTel;
	}
	/**
	 * @return the entpChrg
	 */
	public String getEntpChrg() {
		return entpChrg;
	}
	/**
	 * @param entpChrg the entpChrg to set
	 */
	public void setEntpChrg(String entpChrg) {
		this.entpChrg = entpChrg;
	}
	/**
	 * @return the entpAddr
	 */
	public String getEntpAddr() {
		return entpAddr;
	}
	/**
	 * @param entpAddr the entpAddr to set
	 */
	public void setEntpAddr(String entpAddr) {
		this.entpAddr = entpAddr;
	}
	/**
	 * @return the entpCeo
	 */
	public String getEntpCeo() {
		return entpCeo;
	}
	/**
	 * @param entpCeo the entpCeo to set
	 */
	public void setEntpCeo(String entpCeo) {
		this.entpCeo = entpCeo;
	}
	/**
	 * @return the entpTel
	 */
	public String getEntpTel() {
		return entpTel;
	}
	/**
	 * @param entpTel the entpTel to set
	 */
	public void setEntpTel(String entpTel) {
		this.entpTel = entpTel;
	}
	/**
	 * @return the entpRegNo
	 */
	public String getEntpRegNo() {
		return entpRegNo;
	}
	/**
	 * @param entpRegNo the entpRegNo to set
	 */
	public void setEntpRegNo(String entpRegNo) {
		this.entpRegNo = entpRegNo;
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
	 * @return the entpFax
	 */
	public String getEntpFax() {
		return entpFax;
	}
	/**
	 * @param entpFax the entpFax to set
	 */
	public void setEntpFax(String entpFax) {
		this.entpFax = entpFax;
	}
    
    
    
}
