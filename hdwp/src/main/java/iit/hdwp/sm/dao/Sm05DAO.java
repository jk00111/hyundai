package iit.hdwp.sm.dao;

import iit.hdwp.sm.vo.BrandMstVO;
import iit.hdwp.sm.vo.BrandVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm05DAO extends EgovAbstractMapper {

	/**
	 * 브랜드마스터 조회
	 * */
	public List<BrandMstVO> selectBrandMstList(EgovMap map) {
		return selectList("sm05.selectBrandMstList", map);
	}

	/**
	 * 브랜드마스터 저장
	 * */
	public int saveBrandMst(EgovMap map){
		Integer brandMst = (Integer) map.get("brandMstCd");

		if(brandMst == null){
			insert("sm05.insertBrandMst", map);
			brandMst = (Integer) map.get("mstKey");

			map.put("brandMstCd", brandMst);
			insert("sm05.insertBanKnd", map);
		}else{
			update("sm05.updateBrandMst", map);
			update("sm05.updateBanKnd", map);
		}
		return brandMst;
	}

	/**
	 * 브랜드마스터 저장(점담당)
	 * */
	public int saveBrandMstBrofc(EgovMap map){
		Integer brandMst = (Integer) map.get("brandMstCd");
		update("sm05.updateBrandMstBrofc", map);
		return brandMst;
	}

	/**
	 * 브랜드 저장
	 * */
	public int saveBrand(EgovMap map){
		Integer brandCd = (Integer) map.get("brandCd");
		int result = 0;
		if(brandCd == null){
			insert("sm05.insertBrandInfo", map);
			brandCd = (Integer) map.get("brandCdKey");
			result = 1;
		}else{
			update("sm05.updateBrandInfo", map);
			result = 2;
		}

		return result;
	}

	public List<BrandVO> selectBrandList(EgovMap egovMap) {
		return selectList("sm05.selectBrandList", egovMap);
	}

	/**
	 * 고위험군 목록
	 * */
	public List<EgovMap> selectHighRiskList(EgovMap map){
		return selectList("sm05.selectHighRiskList", map);
	}

	/**
	 * 선택한 고위험군 목록
	 * */
	public List<EgovMap> selectedHighRiskList(EgovMap map){
		return selectList("sm05.selectedHighRiskList", map);
	}

	/**
	 * 선택한 고위험군 저장
	 * */
	public int insertHighRisk(EgovMap map){
		return insert("sm05.insertHighRisk", map);
	}
	/**
	 * 선택한 고위험군 삭제
	 * */
	public int delHighRisk(EgovMap map){
		return delete("sm05.delHighRisk", map);
	}
	/**
	 * 고위험군 목록
	 * */
	public List<EgovMap> selectHighRiskList2(EgovMap map){
		return selectList("sm05.selectHighRiskList2", map);
	}
}
