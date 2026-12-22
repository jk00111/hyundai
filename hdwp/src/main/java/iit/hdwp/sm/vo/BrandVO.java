package iit.hdwp.sm.vo;

import iit.hdwp.cm.vo.CommonVO;

import java.util.List;

public class BrandVO extends CommonVO {
    private Integer   brandCd      ; /* 브랜드코드               NUMBER(22)     */
    private String brandNm         ; /* 브랜드명                 VARCHAR2(200)  */
    private String delYn           ; /* 삭제여부YN_Y삭제         VARCHAR2(1)    */
    private List<BrandVO> list;
	/**
	 * @return the brandCd
	 */
	public Integer getBrandCd() {
		return brandCd;
	}
	/**
	 * @param brandCd the brandCd to set
	 */
	public void setBrandCd(Integer brandCd) {
		this.brandCd = brandCd;
	}
	/**
	 * @return the brandNm
	 */
	public String getBrandNm() {
		return brandNm;
	}
	/**
	 * @param brandNm the brandNm to set
	 */
	public void setBrandNm(String brandNm) {
		this.brandNm = brandNm;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
	}
	/**
	 * @return the list
	 */
	public List<BrandVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<BrandVO> list) {
		this.list = list;
	}

}
