package iit.hdLims.sm.dao;

import iit.hdLims.sm.vo.RoleGpUserVO;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm06DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception {
		return selectList("sm06.selectRoleUserList", egovMap);
	}

	/**
	 * 권한별 유저 저장
	 * */
	public void saveRoleUser(EgovMap map) throws Exception {
		List<RoleGpUserVO> list = new ArrayList<RoleGpUserVO>();
		List<RoleGpUserVO> delList = new ArrayList<RoleGpUserVO>();
		list = (List<RoleGpUserVO>) map.get("list");
		delList = (List<RoleGpUserVO>) map.get("delList");
		if(list != null && list.size() > 0){
			insert("sm06.saveRoleUser", map);
		}

		if(delList != null && delList.size() > 0){
			delete("sm06.deleteRolpUser", map);
		}

	}
}
