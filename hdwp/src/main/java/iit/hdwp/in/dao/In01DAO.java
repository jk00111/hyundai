package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In01VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In01DAO extends EgovAbstractMapper {

	/**
	 * 위생이슈 조회
	 * */
	public   List<In01VO> selectIssueList(EgovMap map) {
		return selectList("in01.selectIssueList", map);
	}

	/**
	 *  저장
	 * */
	public int issueSave(EgovMap map) throws Exception {

		String sityIssueIdx = (String) map.get("sityIssueIdx");
		Integer saveType = 0;
		if(Strings.isEmpty(sityIssueIdx)){
			insert("in01.insertIssue", map);
			saveType = 1;
		}else{
			update("in01.updateIssue", map);
			saveType = 2;
		}
		return saveType;
	}

	/**
	 * 상세보기
	 * */
	public In01VO selectIssue(EgovMap map) throws Exception {
		In01VO in01VO = (In01VO) CommonUtil.mapToObject(selectOne("in01.selectIssue", map), In01VO.class);

		return in01VO;
	}

	/**
	 *  위생이슈 삭제
	 * */
	public int issueDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in01.issueDelete", map);
			saveType = 1;
		return saveType;
	}
}
