package iit.hdLims.sm.controller;

import iit.hdLims.cm.vo.MenuVO;
import iit.hdLims.sm.service.Sm02Service;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm02Service sm02Service;

    /**
	 * 메뉴관리 화면 이동
	 * @return "/sm/sm02"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm02.lims")
    public String sm01() throws Exception {
        return "/sm/sm0201M";
    }

    /**
	 * 메뉴목록 조회
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping("sm/selectMenuList.lims")
	@ResponseBody
	public List<MenuVO> selectMenuList(HttpServletRequest request, MenuVO menuVO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
		return sm02Service.selectMenuList(egovMap);
	}


	/**
	 * 메뉴목록 저장
	 *
	 * @param MenuVO
	 * @return List<MenuVO>
	 * @throws Exception
	 * @retrun List<MenuVO>
	 */
	@RequestMapping("sm/menuSave.lims")
	@ResponseBody
	public int menuSave(HttpServletRequest request, MenuVO menuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
		return sm02Service.menuSave(egovMap);
	}

}
