package iit.hdLims.sm.dao;

import iit.hdLims.sm.vo.RoleGpMenuVO;
import iit.hdLims.sm.vo.RoleGpVO;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm05DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	/**
	 * 권한그룹 조회
	 * */
	public List<RoleGpVO> selectRoleGpList(EgovMap map) {
		return selectList("sm05.selectRoleGpList", map);
	}

	/**
	 * 권한별 메뉴 조회
	 * */
	public List<RoleGpMenuVO> selectRoleMenuList(EgovMap map) {
		return selectList("sm05.selectRoleMenuList", map);
	}

	/**
	 * 권한그룹 저장
	 * */
	@SuppressWarnings("unchecked")
	public void saveRoleGp(EgovMap map) throws Exception{
		List<RoleGpVO> list = new ArrayList<RoleGpVO>();
		list = (List<RoleGpVO>) map.get("list");

		if(list != null && list.size() > 0){
			try{
				insert("sm05.saveRoleGp", map);
			}catch(Exception e){
				 e.printStackTrace();
			}
		}
	}

	/**
	 * 권한별 메뉴 저장
	 * */
	@SuppressWarnings("unchecked")
	public void saveRoleMenu(EgovMap map) throws Exception {
		List<RoleGpMenuVO> list = new ArrayList<RoleGpMenuVO>();
		List<RoleGpMenuVO> delList = new ArrayList<RoleGpMenuVO>();
		list = (List<RoleGpMenuVO>) map.get("list");
		delList = (List<RoleGpMenuVO>) map.get("delList");

		if(delList != null && delList.size() > 0)
			delete("sm05.deleteRolpMenu", map);

		if(list != null && list.size() > 0)
			insert("sm05.saveRoleMenu", map);

	}
}
