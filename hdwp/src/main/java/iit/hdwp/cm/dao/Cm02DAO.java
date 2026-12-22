package iit.hdwp.cm.dao;

import iit.hdwp.in.vo.In02VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

import java.math.BigDecimal;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm02DAO extends EgovAbstractMapper {
	/**
	 * 파일 목록 조회
	 * */
	public List<EgovFormBasedFileVO> selectFileList(EgovMap map) throws Exception {
		return selectList("cm02.selectFileList", map);
	}

	/**
	 * 파일 조회
	 * */
	public EgovFormBasedFileVO selectFile(EgovMap map) throws Exception {
		EgovFormBasedFileVO fileVO = (EgovFormBasedFileVO) CommonUtil.mapToObject(selectOne("cm02.selectFile", map), EgovFormBasedFileVO.class) ;
		return fileVO;
	}

	/**
	 * 파일 저장
	 * */
	public int insertFile(EgovMap map)throws Exception{
		insert("cm02.insertFile", map);
		BigDecimal fileSeqKey = (BigDecimal) map.get("fileSeq");
		return fileSeqKey.intValue();
	}

	/**
	 * 파일 삭제(falg만 수정)
	 * */
	public void deleteFile(EgovMap map) throws Exception{
		update("cm02.deleteFile", map);
	}

	/**
	 * 파일 키 채번
	 * */
	public String selectFileKey() {
		return selectOne("cm02.selectFileKey",null);
	}
	/**
	 * 팝업 목록 조회
	 * */
	public List<String> selectPopList() throws Exception {
		return selectList("cm02.selectPopList");
	}

	public List<In02VO> selectLawordListMain(EgovMap map) {
		return selectList("cm02.selectLawordListMain", map);
	}

	/**
	 * 교육자료 팝업 목록 조회
	 * */
	public List<String> selectEdcPopList() throws Exception {
		return selectList("cm02.selectEdcPopList");
	}

	/**
	 * 성적서 팝업 파일명 조회
	 * */
	public String selectReportName(Integer reqNo) throws Exception {
		return selectOne("cm02.selectReportName",reqNo);
	}
}
