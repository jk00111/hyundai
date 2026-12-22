package iit.hdwp.cp.dao;

import iit.hdwp.cp.vo.ComplainChkVO;
import iit.hdwp.cp.vo.ComplainVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cp01DAO extends EgovAbstractMapper {

	/**
	 * 컴플레인 조회
	 * */
	public ComplainVO selectComplain(EgovMap map) throws Exception {
		ComplainVO vo = (ComplainVO) CommonUtil.mapToObject(selectOne("cp01.selectComplain", map), ComplainVO.class);
		List<ComplainChkVO> checkList = selectList("cp01.selectListComplainChk", map);
		vo.setCheckList(checkList);
		return vo;
	}

	/**
	 * 컴플레인 목록 조회
	 * */
	public List<ComplainVO> selectListComplain(EgovMap map) throws Exception {
		return selectList("cp01.selectListComplain", map);
	}

	/**
	 * 컴플레인 집계
	 * */
	public List<ComplainVO> complainCount(EgovMap map) throws Exception {
		return selectList("cp01.complainCount", map);
	}

	/**
	 * 컴플레인 저장
	 * */
	public ComplainVO saveComplain(EgovMap egovMap) throws Exception {
		ComplainVO vo = (ComplainVO) CommonUtil.mapToObject(egovMap, ComplainVO.class);
		update("cp01.saveComplain", egovMap);

		if(vo.getComplainIdx() == null){
			vo.setComplainIdx((Integer) egovMap.get("complainIdxKey"));
		}
		List<ComplainVO> checkList =  (List<ComplainVO>) egovMap.get("checkList");
		if(checkList != null && checkList.size() > 0){
			egovMap.put("complainIdx", vo.getComplainIdx());
			delete("cp01.delComplainChk", egovMap);
			insert("cp01.insertComplainChk", egovMap);
		}

		return vo;
	}

	/**
	 * 컴플레인 저장
	 * */
	public int deleteComplain(EgovMap egovMap) throws Exception {
		int delete = delete("cp01.deleteComplain", egovMap);
		return delete;
	}

}
