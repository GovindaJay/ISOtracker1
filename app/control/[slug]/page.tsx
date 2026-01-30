import ControlEditor from './ControlEditor'
export default function ControlPage({params}:{params:{slug:string}}){ return <ControlEditor slug={params.slug}/> }