package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In0102VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In0102DAO extends EgovAbstractMapper {

	/**
	 * 위생이슈 조회
	 * */
	public   List<In0102VO> selectIssueList(EgovMap map) {
		return selectList("in0102.selectIssueList", map);
	}

	/**
	 *  저장
	 * */
	public int issueSave(EgovMap map) throws Exception {

		String sityIssueIdx = (String) map.get("sityIssueIdx");
		Integer saveType = 0;
		if(Strings.isEmpty(sityIssueIdx)){
			insert("in0102.insertIssue", map);
			saveType = 1;
		}else{
			update("in0102.updateIssue", map);
			saveType = 2;
		}
		return saveType;
	}

	/**
	 * 상세보기
	 * */
	public In0102VO selectIssue(EgovMap map) throws Exception {
		In0102VO in01VO = (In0102VO) CommonUtil.mapToObject(selectOne("in0102.selectIssue", map), In0102VO.class);

		return in01VO;
	}

	/**
	 *  위생이슈 삭제
	 * */
	public int issueDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in0102.issueDelete", map);
			saveType = 1;
		return saveType;
	}
}
