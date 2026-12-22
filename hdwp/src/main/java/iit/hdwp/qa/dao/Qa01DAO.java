package iit.hdwp.qa.dao;

import iit.hdwp.qa.vo.QnaVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Qa01DAO extends EgovAbstractMapper {
	/**
	 * qna 조회
	 * */
	public QnaVO selectQna(EgovMap map) throws Exception {
		return (QnaVO) CommonUtil.mapToObject(selectOne("qa01.selectQna", map), QnaVO.class);
	}

	/**
	 * qna 목록 조회
	 * */
	public List<QnaVO> selectListQna(EgovMap map) throws Exception {
		return selectList("qa01.selectListQna", map);
	}

	/**
	 * qna 저장
	 * */
	public QnaVO saveQna(EgovMap egovMap) throws Exception {
		QnaVO vo = (QnaVO) CommonUtil.mapToObject(egovMap, QnaVO.class);
		update("qa01.saveQna", egovMap);
		if(vo.getQnaIdx() == null){
			vo.setQnaIdx((Integer) egovMap.get("qnaIdxKey"));
		}
		return vo;
	}

	public void updateAnswerUser(EgovMap egovMap)throws Exception {
		update("qa01.updateAnswerUser", egovMap);
	}

	/**
	 * qna 저장
	 * */
	public int deleteQna(EgovMap egovMap) throws Exception {
		int delete = delete("qa01.deleteQna", egovMap);
		return delete;
	}
}
