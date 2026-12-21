package iit.hdLims.cm.dao;

import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.egov.file.EgovFormBasedFileVO;

import java.math.BigDecimal;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm02DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	/**
	 * 파일 목록 조회
	 * */
	public List<EgovFormBasedFileVO> selectFileList(EgovMap map) throws Exception {
		String fileSe = (String) map.get("fileSe");
		String sqlId  = ("LM01".equals(fileSe))?"cm02.selectLabelFileList":"cm02.selectFileList";
		return selectList(sqlId, map);
	}

	/**
	 * 파일 조회
	 * */
	public EgovFormBasedFileVO selectFile(EgovMap map) throws Exception {

		String fileSe = (String) map.get("fileSe");
		String sqlId  = ("LM01".equals(fileSe))?"cm02.selectLabelFile":"cm02.selectFile";

		EgovFormBasedFileVO fileVO = (EgovFormBasedFileVO) CommonUtil.mapToObject(selectOne(sqlId, map), EgovFormBasedFileVO.class) ;
		return fileVO;
	}

	/**
	 * 파일 저장
	 * */
	public int insertFile(EgovMap map)throws Exception{

		String fileSe = (String) map.get("fileSe");
		BigDecimal fileSeqKey;

		String sqlId  = ("LM01".equals(fileSe))?"cm02.insertLabelFile":"cm02.insertFile";

		insert(sqlId, map);
		fileSeqKey = (BigDecimal) map.get("fileSeq");

		return fileSeqKey.intValue();
	}

	/**
	 * 파일 삭제(falg만 수정)
	 * */
	public void deleteFile(EgovMap map) throws Exception{

		String fileSe = (String) map.get("fileSe");

		String sqlId  = ("LM01".equals(fileSe))?"cm02.deleteLabelFile":"cm02.deleteFile";
		update(sqlId, map);
	}

	/**
	 * 파일 키 채번
	 * */
	public String selectFileKey(EgovMap map) {

		String fileSe = (String) map.get("fileSe");
		String sqlId  = ("LM01".equals(fileSe))?"cm02.selectLabelFileKey":"cm02.selectFileKey";
		return selectOne(sqlId, null);
	}

	/**
	 * 파일 삭제(falg만 수정), 분석일지(유해물질) 파일삭제
	 * */
	public int deleteDiarFile(EgovMap map) throws Exception{
		return update("cm02.deleteDiarFile", map);
	}
	/**
	 * 성적서 팝업 파일명 조회
	 * */
	public String selectReportName(Integer reqNo) throws Exception {
		return selectOne("cm02.selectReportName",reqNo);
	}
}
