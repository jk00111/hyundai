package iit.hdLims.sm.dao;

import iit.hdLims.cm.vo.OrganizationVO;
import iit.hdLims.mn.vo.UserInfoVO;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm03DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	public List<UserInfoVO> selectUserList(EgovMap egovMap) {
		return selectList("sm03.selectUserList",egovMap);
	}

	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) {
		return selectList("sm03.selectSelUserList",egovMap);
	}

	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) {
		return selectList("sm03.selectDrmUserList",egovMap);
	}

	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) {
		return selectList("sm03.selectSelDrmUserList",egovMap);
	}

	/**
	 * SM_USER 저장
	 * @return
	 * */
	public void saveSmUser(EgovMap map) throws Exception {
		List<UserInfoVO> list = new ArrayList<UserInfoVO>();
		list = (List<UserInfoVO>) map.get("list");
		if(list != null && list.size() > 0){
			insert("sm03.saveSmUser", map);
		}
	}

	/**
	 * 비밀번호 초기화
	 * @return
	 * */
	public void reSetPw(EgovMap map) throws Exception {
		update("sm03.smUserPwReSet", map);
	}

	public List<OrganizationVO> selectOrganizationList(EgovMap egovMap) {
		return selectList("sm03.selectOrganizationList", egovMap);
	}
}
