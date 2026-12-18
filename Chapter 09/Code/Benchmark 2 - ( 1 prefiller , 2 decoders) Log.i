Benchmark 2 - ( 1 prefiller , 2 decoders )

jovyan@experiment1-0:~$ vllm bench serve  --backend openai  --base-url http://localhost:8192  --model /home/jovyans/meta-llama_llama-3.2-1b  --dataset-name sharegpt  --dataset-path "/home/jovyan/ShareGPT_V3_unfiltered_cleaned_split.json"  --num-prompts 1000  --input-len 512  --output-len 128  --max-concurrency 20
Namespace(subparser='bench', bench_type='serve', dispatch_function=<function BenchmarkServingSubcommand.cmd at 0x7f658f4879c0>, trust_remote_code=False, seed=0, num_prompts=1000, dataset_name='sharegpt', no_stream=False, dataset_path='/home/jovyan/ShareGPT_V3_unfiltered_cleaned_split.json', no_oversample=False, skip_chat_template=False, enable_multimodal_chat=False, disable_shuffle=False, custom_output_len=256, spec_bench_output_len=256, spec_bench_category=None, sonnet_input_len=550, sonnet_output_len=150, sonnet_prefix_len=200, sharegpt_output_len=None, blazedit_min_distance=0.0, blazedit_max_distance=1.0, asr_max_audio_len_sec=inf, asr_min_audio_len_sec=0.0, random_input_len=1024, random_output_len=128, random_range_ratio=0.0, random_prefix_len=0, random_batch_size=1, no_reranker=False, random_mm_base_items_per_request=1, random_mm_num_mm_items_range_ratio=0.0, random_mm_limit_mm_per_prompt={'image': 255, 'video': 1}, random_mm_bucket_config={(256, 256, 1): 0.5, (720, 1280, 1): 0.5, (720, 1280, 16): 0.0}, hf_subset=None, hf_split=None, hf_name=None, hf_output_len=None, prefix_repetition_prefix_len=256, prefix_repetition_suffix_len=256, prefix_repetition_num_prefixes=10, prefix_repetition_output_len=128, label=None, backend='openai', base_url='http://localhost:8192', host='127.0.0.1', port=8000, endpoint='/v1/completions', header=None, max_concurrency=20, model='/home/jovyans/meta-llama_llama-3.2-1b', input_len=512, output_len=128, tokenizer=None, tokenizer_mode='auto', use_beam_search=False, logprobs=None, request_rate=inf, burstiness=1.0, disable_tqdm=False, num_warmups=0, profile=False, save_result=False, save_detailed=False, append_result=False, metadata=None, result_dir=None, result_filename=None, ignore_eos=False, percentile_metrics=None, metric_percentiles='99', goodput=None, request_id_prefix='bench-cb889c79-', top_p=None, top_k=None, min_p=None, temperature=None, frequency_penalty=None, presence_penalty=None, repetition_penalty=None, served_model_name=None, lora_modules=None, lora_assignment='random', ramp_up_strategy=None, ramp_up_start_rps=None, ramp_up_end_rps=None, ready_check_timeout_sec=0, extra_body=None, skip_tokenizer_init=False, insecure=False, plot_timeline=False, timeline_itl_thresholds=[25.0, 50.0], plot_dataset_stats=False)
WARNING: vllm bench serve no longer sets temperature==0 (greedy) in requests by default. The default will be determined on the server side and can be model/API specific. For the old behavior, include --temperature=0.
Starting initial single prompt test run...
Skipping endpoint ready check.
Starting main benchmark run...
Traffic request rate: inf
Burstiness factor: 1.0 (Poisson process)
Maximum request concurrency: 20
100%|█████████████████████████████████████████████████████████████████████████████████| 1000/1000 [01:00<00:00, 16.44it/s]
tip: install termplotlib and gnuplot to plot the metrics
============ Serving Benchmark Result ============
Successful requests:                     1000      
Failed requests:                         0         
Maximum request concurrency:             20        
Benchmark duration (s):                  60.84     
Total input tokens:                      224330    
Total generated tokens:                  69201     
Request throughput (req/s):              16.44     
Output token throughput (tok/s):         1137.48   
Peak output token throughput (tok/s):    1313.00   
Peak concurrent requests:                44.00     
Total token throughput (tok/s):          4824.86   
---------------Time to First Token----------------
Mean TTFT (ms):                          136.02    
Median TTFT (ms):                        114.10    
P99 TTFT (ms):                           559.52    
-----Time per Output Token (excl. 1st token)------
Mean TPOT (ms):                          15.50     
Median TPOT (ms):                        15.60     
P99 TPOT (ms):                           19.37     
---------------Inter-token Latency----------------
Mean ITL (ms):                           15.57     
Median ITL (ms):                         9.89      
P99 ITL (ms):                            54.18     
==================================================
