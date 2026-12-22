package iit.hdwp.po.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.po.service.Po02Service;
import iit.hdwp.po.vo.Po02VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Po02Controller {
	@Autowired
	private Po02Service po02Service;
	
	/**
	 * 농장 조회 화면 
	 * @return "/po/po0201M"
	 * @exception Exception
	 */
    @RequestMapping(value="po/po0201M.hdwp")
    public String selectFarmPlantList() throws Exception {
        return "/po/po0201M";
        
    }
    
    /**
	 * 농장 조회
	 *
	 * @param Po02VO
	 * @return List<Po02VO>
	 * @throws Exception
	 * @retrun List<Po02VO>
	*/
	@RequestMapping("po/selectFarmPlant.hdwp")
	@ResponseBody
	public List<Po02VO> selectFarmPlant(HttpServletRequest request, Po02VO Po02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po02VO);
		System.out.println(egovMap);
		return po02Service.selectFarmPlant(egovMap);
	}
	
	/**
	 * 분석결과
	 */
	@RequestMapping(value = "po/parmPlantResult.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Po02VO> parmPlantResult(HttpServletRequest request,@RequestBody Po02VO Po02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po02VO);
		System.out.println(egovMap);
		return po02Service.parmPlantResult(egovMap);
	}
	
	/**
   	 * 농장 등록/상세보기 화면 
   	 * @return "/po/po0201I"
   	 * @exception Exception
   	 */
       @RequestMapping(value="po/po0201I.hdwp")
       public String selectFarmPlantPop(HttpServletRequest request,Model model, Po02VO po02VO) throws Exception {
    	   boolean auth = false;
    	   String farmPlantCd = null;
    	   if(po02VO.getFarmPlantCd() == null){
	    		auth = true;
	    	}else{
	    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
	    		if(po02VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())
	    				){
	    			auth = true;
	    		}
	    		   farmPlantCd = po02VO.getFarmPlantCd();
         	}
    	   model.addAttribute("auth", auth);
    	   model.addAttribute("farmPlantCd", farmPlantCd);
    	   model.addAttribute("viewMode", po02VO.getViewMode());
           return "/po/po0201I";
           
       }
       
       /**
   	 * 농장 등록
   	 *
   	 * @param po02VO
   	 * @return List<po02VO>
   	 * @throws Exception
   	 * @retrun List<po02VO>
   	 */
   	@RequestMapping("po/farmPlantSave.hdwp")
   	@ResponseBody
   	public int farmPlantSave(HttpServletRequest request, Po02VO Po02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Po02VO);
   		return po02Service.farmPlantSave(egovMap);
   	}
   	
   	/**
	 * 농장 상세보기 조회
	 * @param Po02VO
	 * @return Po02VO
	 * @exception Exception
	 */
    @RequestMapping(value="po/farmPlantDtl.hdwp")
	@ResponseBody
	public Po02VO farmPlantDtl(HttpServletRequest request, Po02VO po02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(po02VO);
		return po02Service.farmPlantDtl(egovMap);
	}
    
    /**
   	 * 농장 삭제
   	 *
   	 * @param po02VO
   	 * @return List<po02VO>
   	 * @throws Exception
   	 * @retrun List<po02VO>
   	 */
   	@RequestMapping("po/farmPlantDelete.hdwp")
   	@ResponseBody
   	public int farmPlantDelete(HttpServletRequest request, Po02VO Po02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Po02VO);
   		return po02Service.farmPlantDelete(egovMap);
   	}
}
